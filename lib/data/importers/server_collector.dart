import 'package:bitsky/data/importers/import_helpers.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/domain/models/port_rule.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:bitsky/domain/new_id.dart';

/// Ein Sprungserver, wie ihn ein anderes Programm nennt: mit dem Namen eines
/// Eintrags oder mit einer Adresse.
typedef JumpTarget = ({String host, Object? port, String user});

/// Sammelt Server aus der Datei eines anderen Programms und ergänzt, was in
/// allen gleich ist: Symbol, Schlüssel, Sprungserver und Hinweise.
class ServerCollector {
  /// [_defaultUser] gilt, wenn kein Benutzer angegeben ist.
  new(this._files, this._defaultUser);

  final ImportFiles _files;
  final String? _defaultUser;

  final _keys = KeyCollector();
  final _servers = <ImportedServer>[];
  final _notes = <ImportNote>[];
  final _jumps = <String, JumpTarget>{};

  void note(ImportNoteKind kind, String subject) {
    final note = ImportNote(kind, subject);
    if (!_notes.contains(note)) _notes.add(note);
  }

  /// Ein `null` in [ports] steht für eine Weiterleitung, die sich nicht
  /// übernehmen lässt. [lockedPassword] heißt: Es gibt ein Passwort, aber nur
  /// verschlüsselt.
  void add({
    required String name,
    required String host,
    Object? port,
    String user = '',
    String group = '',
    String? password,
    bool lockedPassword = false,
    String keyFile = '',
    String? pem,
    String? passphrase,
    JumpTarget? jump,
    List<PortRule?> ports = const [],
  }) {
    final address = host.trim();
    final title = name.trim().isEmpty ? address : name.trim();
    if (address.isEmpty) return note(ImportNoteKind.noHost, title);
    var login = user.trim();
    if (login.isEmpty) {
      login = _defaultUser ?? 'root';
      note(ImportNoteKind.userGuessed, '$title ($login)');
    }
    if (ports.contains(null)) note(ImportNoteKind.portForwarding, title);
    final (key, missing) = _keyFrom(title, keyFile.trim(), pem, passphrase);
    final secret = password == null || password.isEmpty ? null : password;
    if (lockedPassword && secret == null && key == null) {
      note(ImportNoteKind.passwordLocked, title);
    }
    final server = Server(
      id: newId(),
      name: title,
      host: address,
      port: _portOf(port),
      user: login,
      group: group.trim(),
      icon: guessIcon('$title $address'),
      ports: ports.nonNulls.toList(),
    );
    if (jump != null && jump.host.trim().isNotEmpty) _jumps[server.id] = jump;
    _servers.add(
      ImportedServer(
        server: server,
        password: secret,
        key: key,
        missingKeyFile: missing,
      ),
    );
  }

  ImportResult result() {
    for (final MapEntry(key: id, value: jump) in _jumps.entries) {
      final index = _servers.indexWhere((s) => s.server.id == id);
      final item = _servers[index];
      final jumpId = _jumpId(jump);
      if (jumpId == id) {
        note(ImportNoteKind.jumpHost, item.server.name);
      } else {
        _servers[index] = item.copyWith.server(jumpId: jumpId);
      }
    }
    return ImportResult(
      servers: _servers,
      notes: _notes,
      hostKeys: readHostKeys(_files, _servers),
    );
  }

  /// Sucht den Sprungserver unter den gefundenen. Fehlt er, bekommt er einen
  /// eigenen Eintrag.
  String _jumpId(JumpTarget jump) {
    final host = jump.host.trim();
    final port = _portOf(jump.port);
    final user = jump.user.trim();
    for (final ImportedServer(:server) in _servers) {
      if (server.name == host && jump.port == null && user.isEmpty) {
        return server.id;
      }
      if (server.host == host &&
          server.port == port &&
          (user.isEmpty || server.user == user)) {
        return server.id;
      }
    }
    add(name: host, host: host, port: port, user: user);
    return _servers.last.server.id;
  }

  (SshKey?, String? missing) _keyFrom(
    String title,
    String path,
    String? pem,
    String? passphrase,
  ) {
    var content = pem == null || pem.trim().isEmpty ? null : pem;
    if (content == null) {
      if (path.isEmpty) return (null, null);
      content = findFile(_files, path)?.value;
      if (content == null) return (null, baseName(path));
    }
    final name = path.isEmpty ? title : baseName(path);
    final key = _keys.add(content, name: name, passphrase: passphrase);
    if (key == null) note(ImportNoteKind.keyUnusable, name);
    return (key, null);
  }

  static int _portOf(Object? value) {
    final port = int.tryParse('${value ?? ''}'.trim());
    return port == null || port < 1 || port > 65535 ? 22 : port;
  }
}

/// Eine Datei aus Abschnitten mit `Name=Wert`, wie viele Windows-Programme sie
/// schreiben. Zeilen vor dem ersten Abschnitt stehen unter `''`.
Map<String, Map<String, String>> readIni(String text) {
  final sections = <String, Map<String, String>>{};
  var current = sections[''] = {};
  for (final raw in text.split(RegExp(r'\r\n|\r|\n'))) {
    final line = raw.trim();
    if (line.startsWith('[') && line.endsWith(']')) {
      current = sections.putIfAbsent(
        line.substring(1, line.length - 1),
        () => {},
      );
      continue;
    }
    final split = line.indexOf('=');
    if (split < 1 || line.startsWith(';')) continue;
    current[line.substring(0, split).trim()] = line.substring(split + 1).trim();
  }
  return sections;
}

/// Verbindet verschachtelte Ordner zu einem Gruppennamen.
String groupName(Iterable<String> folders) =>
    folders.map((name) => name.trim()).where((n) => n.isNotEmpty).join(' / ');

/// Löst `%20` auf. Je nach Programm und Alter steckt UTF-8 oder die
/// Windows-Kodierung dahinter.
String percentDecode(String text) {
  for (final decode in [
    Uri.decodeComponent,
    (String text) => text.replaceAllMapped(
      RegExp('%([0-9a-fA-F]{2})'),
      (match) => String.fromCharCode(int.parse(match[1]!, radix: 16)),
    ),
  ]) {
    try {
      return decode(text).replaceAll('\uFEFF', '');
    } on Object {
      // Dann mit der nächsten Kodierung.
    }
  }
  return text;
}
