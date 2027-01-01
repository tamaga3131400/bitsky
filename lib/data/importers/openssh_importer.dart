import 'dart:convert';

import 'package:bitsky/data/importers/import_helpers.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/domain/models/port_rule.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:bitsky/domain/new_id.dart';

/// Liest den Ordner `.ssh`: `config` mit `Include`, Schlüssel und
/// `known_hosts`. [defaultUser] gilt, wenn kein Benutzer angegeben ist.
ImportResult importOpenSsh(ImportFiles files, {String? defaultUser}) =>
    _OpenSshReader(files, defaultUser).read();

/// Eine Zeile aus `config` mit dem Block, in dem sie steht.
typedef _Option = ({List<String> patterns, String keyword, String value});

class _OpenSshReader {
  new(this._files, this._defaultUser);

  final ImportFiles _files;
  final String? _defaultUser;

  final _keys = KeyCollector();
  final _notes = <ImportNote>[];
  final _options = <_Option>[];
  final _aliases = <String>{};

  /// `ProxyJump` je Server.
  final _jumps = <String, String>{};

  // Gilt für Zeilen vor dem ersten `Host`.
  static const _everywhere = ['*'];

  /// Diese Schlüssel probiert `ssh` von selbst.
  static const _defaultKeys = ['id_ed25519', 'id_ecdsa', 'id_rsa'];

  void _note(ImportNoteKind kind, String subject) {
    final note = ImportNote(kind, subject);
    if (!_notes.contains(note)) _notes.add(note);
  }

  ImportResult read() {
    final config = _mainConfig();
    if (config == null) throw const ImportException();
    _readConfig(config.value, _everywhere, {config.key});
    final servers = {for (final alias in _aliases) alias: _serverFor(alias)};
    _connectJumps(servers);
    return ImportResult(
      servers: servers.values.toList(),
      notes: _notes,
      hostKeys: readHostKeys(_files, servers.values.toList()),
    );
  }

  /// Trägt die Sprungserver ein. Ein Ziel wie `admin@tor:2200`, das nicht als
  /// `Host` in der Datei steht, wird ein eigener Eintrag.
  void _connectJumps(Map<String, ImportedServer> servers) {
    for (final alias in _jumps.keys.toList()) {
      final target = RegExp(r'^(?:ssh://)?(?:([^@]+)@)?([^@:,/]+)(?::(\d+))?$')
          .firstMatch(_jumps[alias]!);
      // Mehrere hintereinander gälten sonst auch für den ersten Server selbst.
      if (target == null) {
        _note(ImportNoteKind.jumpHost, alias);
        continue;
      }
      final [user, name, port] = target.groups([1, 2, 3]);
      final reference = user == null && port == null ? name! : target[0]!;
      final jump = servers.putIfAbsent(reference, () {
        final found = _serverFor(name!);
        return found.copyWith.server(
          user: user ?? found.server.user,
          port: int.tryParse(port ?? '') ?? found.server.port,
        );
      });
      servers[alias] = servers[alias]!.copyWith.server(jumpId: jump.server.id);
    }
  }

  MapEntry<String, String>? _mainConfig() {
    final byName = _files.entries.where((f) => f.key == 'config').firstOrNull;
    if (byName != null) return byName;
    final hostLine = RegExp(
      r'^[ \t]*Host[ \t=]+\S',
      multiLine: true,
      caseSensitive: false,
    );
    return _files.entries.where((f) => hostLine.hasMatch(f.value)).firstOrNull;
  }

  /// [outer] ist der Block, in dem ein `Include` steht.
  void _readConfig(String text, List<String> outer, Set<String> open) {
    var patterns = outer;
    for (final line in const LineSplitter().convert(text)) {
      final words = _split(line);
      if (words.length < 2) continue;
      final keyword = words.first.toLowerCase();
      final values = words.sublist(1);
      switch (keyword) {
        case 'host':
          patterns = values;
          _aliases.addAll(values.where((v) => !v.contains(RegExp('[*?!]'))));
        case 'match':
          final everywhere =
              values.length == 1 && values.single.toLowerCase() == 'all';
          patterns = everywhere ? _everywhere : const [];
          if (!everywhere) {
            _note(ImportNoteKind.matchBlock, values.join(' '));
          }
        case 'include':
          for (final value in values) {
            _include(value, patterns, open);
          }
        default:
          _options.add((
            patterns: patterns,
            keyword: keyword,
            value: values.join(' '),
          ));
      }
    }
  }

  void _include(String reference, List<String> patterns, Set<String> open) {
    final path = reference.replaceFirst(RegExp(r'^(~|\$HOME|%d)/'), '');
    final inside = path.startsWith('.ssh/')
        ? path.substring(5)
        : path.contains('/.ssh/')
        ? path.split('/.ssh/').last
        : path == reference
        ? path
        : null;
    final files = inside == null || inside.startsWith('/')
        ? const <MapEntry<String, String>>[]
        : [
            for (final file in _files.entries)
              if (_matches(inside, file.key)) file,
          ];
    if (files.isEmpty && !reference.contains('*')) {
      _note(ImportNoteKind.includeOutside, reference);
    }
    for (final file in files) {
      // Eine Datei, die sich selbst einbindet, darf nicht endlos laufen.
      if (open.contains(file.key)) continue;
      _readConfig(file.value, patterns, {...open, file.key});
    }
  }

  /// Zerlegt eine Zeile. `Port 22`, `Port=22` und `Port = "22"` sind gleich.
  static List<String> _split(String line) {
    final text = line.trim();
    if (text.isEmpty || text.startsWith('#')) return const [];
    final keyword = RegExp(r'^[^\s=]+').stringMatch(text);
    if (keyword == null) return const [];
    final rest = text
        .substring(keyword.length)
        .replaceFirst(RegExp(r'^\s*=?\s*'), '');
    final words = <String>[];
    for (final match in RegExp(r'"([^"]*)"|(\S+)').allMatches(rest)) {
      final word = match.group(1) ?? match.group(2)!;
      if (match.group(2) != null && word.startsWith('#')) break;
      words.add(word);
    }
    return [keyword, ...words];
  }

  static bool _matches(String pattern, String text) => RegExp(
    '^${RegExp.escape(pattern).replaceAll(r'\*', '.*').replaceAll(r'\?', '.')}'
    r'$',
  ).hasMatch(text);

  static bool _applies(List<String> patterns, String alias) {
    var applies = false;
    for (final pattern in patterns) {
      if (pattern.startsWith('!')) {
        if (_matches(pattern.substring(1), alias)) return false;
      } else if (_matches(pattern, alias)) {
        applies = true;
      }
    }
    return applies;
  }

  ImportedServer _serverFor(String alias) {
    final values = <String, List<String>>{};
    for (final option in _options) {
      if (_applies(option.patterns, alias)) {
        values.putIfAbsent(option.keyword, () => []).add(option.value);
      }
    }
    // Bei OpenSSH gilt immer der erste Treffer.
    String? first(String keyword) => values[keyword]?.first;
    bool isSet(String keyword) =>
        values.containsKey(keyword) && first(keyword)!.toLowerCase() != 'none';

    final host = (first('hostname') ?? alias)
        .replaceAll('%h', alias)
        .replaceAll('%%', '%');
    var user = first('user');
    if (user == null) {
      user = _defaultUser ?? 'root';
      _note(ImportNoteKind.userGuessed, '$alias ($user)');
    }
    if (isSet('proxyjump')) _jumps[alias] = first('proxyjump')!;
    if (isSet('proxycommand')) _note(ImportNoteKind.proxy, alias);
    final ports = <PortRule>[];
    for (final forward in values['localforward'] ?? const <String>[]) {
      final rule = _localForward(forward);
      if (rule == null) {
        _note(ImportNoteKind.portForwarding, alias);
      } else {
        ports.add(rule);
      }
    }
    if (['remoteforward', 'dynamicforward'].any(isSet)) {
      _note(ImportNoteKind.portForwarding, alias);
    }

    final server = Server(
      id: newId(),
      name: alias,
      host: host,
      port: int.tryParse(first('port') ?? '') ?? 22,
      user: user,
      icon: guessIcon('$alias $host'),
      ports: ports,
    );
    final (key, missing) = _keyFor(
      (values['identityfile'] ?? const [])
          .where((path) => path.toLowerCase() != 'none')
          .map(
            (path) => path
                .replaceAll('%h', host)
                .replaceAll('%n', alias)
                .replaceAll('%r', user!)
                .replaceAll('%%', '%'),
          )
          .toList(),
    );
    return ImportedServer(server: server, key: key, missingKeyFile: missing);
  }

  /// `[Adresse:]Port Ziel:Port`, IPv6 in eckigen Klammern.
  static PortRule? _localForward(String text) {
    final match = RegExp(
      r'^(?:\S+[:/])?(\d+)\s+(?:\[([^\]]+)\]|([^\s:/]+))[:/](\d+)$',
    ).firstMatch(text.trim());
    if (match == null) return null;
    return portRule(
      localPort: match[1],
      host: match[2] ?? match[3],
      port: match[4],
    );
  }

  (SshKey?, String? missing) _keyFor(List<String> references) {
    if (references.isEmpty) {
      for (final name in _defaultKeys) {
        final pem = _files[name];
        final key = pem == null ? null : _keys.add(pem, name: name);
        if (key != null) return (key, null);
      }
      return (null, null);
    }
    String? missing;
    for (final reference in references) {
      final file = findFile(_files, reference);
      if (file == null) {
        missing ??= baseName(reference);
        continue;
      }
      final key = _keys.add(file.value, name: baseName(file.key));
      if (key != null) return (key, null);
      _note(ImportNoteKind.keyUnusable, baseName(file.key));
    }
    return (null, missing);
  }
}
