import 'dart:convert';

import 'package:bitsky/data/importers/import_helpers.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/domain/models/port_rule.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:bitsky/domain/new_id.dart';

/// Liest den Ordner, den `termius-export` schreibt: `export.json`, die
/// Schlüssel in `keys` und `keys-unlinked` und `known_hosts`. Termius selbst
/// hat keinen Export. [defaultUser] gilt, wenn kein Benutzer angegeben ist.
ImportResult importTermius(ImportFiles files, {String? defaultUser}) {
  final Map<String, dynamic> export;
  try {
    export = jsonDecode(
      files.values.firstWhere(isTermiusExport),
    ) as Map<String, dynamic>;
  } on Object {
    throw const ImportException();
  }
  return _TermiusReader(files, defaultUser).read(export);
}

/// `termius-export` nennt am Anfang die Version seines Formats.
bool isTermiusExport(String text) =>
    RegExp(r'^\s*\{\s*"model_version"\s*:').hasMatch(text);

class _TermiusReader {
  new(this._files, this._defaultUser);

  final ImportFiles _files;
  final String? _defaultUser;

  final _keys = KeyCollector();
  final _notes = <ImportNote>[];

  /// Name und Passphrase zu jeder Schlüsseldatei.
  final _keyInfo = <String, ({String label, String? passphrase})>{};

  ImportResult read(Map<String, dynamic> export) {
    final keyRows = _rows(export['keys']);
    for (final row in keyRows) {
      _keyInfo[_text(row['file'])] = (
        label: _text(row['label']),
        passphrase: _secret(row['passphrase']),
      );
    }
    final servers = [
      for (final row in _rows(export['hosts'])) ?_serverFrom(row),
    ];
    final used = {for (final server in servers) ?server.key?.id};
    return ImportResult(
      servers: servers,
      looseKeys: {for (final row in keyRows) ?_keyAt(_text(row['file'])).$1}
          .where((key) => !used.contains(key.id))
          .toList(),
      hostKeys: readHostKeys(_files, servers),
      notes: _notes,
    );
  }

  ImportedServer? _serverFrom(Map<String, dynamic> row) {
    final host = _text(row['address']);
    final label = _text(row['label']);
    final name = label.isEmpty ? host : label;
    if (host.isEmpty) {
      _note(ImportNoteKind.noHost, name);
      return null;
    }
    var user = _text(row['username']);
    if (user.isEmpty) {
      user = _defaultUser ?? 'root';
      _note(ImportNoteKind.userGuessed, '$name ($user)');
    }
    if (row['proxy'] != null) _note(ImportNoteKind.proxy, name);
    final ports = <PortRule>[];
    for (final forward in _rows(row['forwards'])) {
      final rule = forward['type'] == 'Local'
          ? portRule(
              localPort: forward['local_port'],
              host: forward['target_host'],
              port: forward['target_port'],
              name: forward['label'],
            )
          : null;
      if (rule == null) {
        _note(ImportNoteKind.portForwarding, name);
      } else {
        ports.add(rule);
      }
    }
    final (key, missing) = _keyAt(_text(row['identity_file']));
    return ImportedServer(
      server: Server(
        id: newId(),
        name: name,
        host: host,
        port: row['port'] is int ? row['port'] as int : 22,
        user: user,
        group: _text(row['group']),
        icon: guessIcon('$name $host'),
        ports: ports,
      ),
      password: _secret(row['password']),
      key: key,
      missingKeyFile: missing,
    );
  }

  (SshKey?, String? missing) _keyAt(String path) {
    if (path.isEmpty) return (null, null);
    // Zwei Schlüssel können gleich heißen, einer in `keys`, einer in
    // `keys-unlinked`. Deshalb zuerst mit dem Ordner suchen.
    final parts = path.split(RegExp(r'[/\\]'));
    final inFolder = parts.skip(parts.length - 2).join('/');
    final pem = _files[inFolder] ?? findFile(_files, path)?.value;
    if (pem == null) return (null, parts.last);
    final info = _keyInfo[path];
    final key = _keys.add(
      pem,
      name: info == null || info.label.isEmpty ? parts.last : info.label,
      passphrase: info?.passphrase,
    );
    if (key == null) _note(ImportNoteKind.keyUnusable, parts.last);
    return (key, null);
  }

  void _note(ImportNoteKind kind, String subject) {
    final note = ImportNote(kind, subject);
    if (!_notes.contains(note)) _notes.add(note);
  }

  static List<Map<String, dynamic>> _rows(Object? value) => value is List
      ? value.whereType<Map<String, dynamic>>().toList()
      : const [];

  static String _text(Object? value) => value is String ? value.trim() : '';

  /// Mit `--no-secrets` steht statt des Passworts nur dieser Hinweis da.
  static String? _secret(Object? value) =>
      value is! String || value.isEmpty || value == '<omitted>' ? null : value;
}
