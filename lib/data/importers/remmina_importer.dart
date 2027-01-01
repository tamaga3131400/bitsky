import 'package:bitsky/data/importers/import_helpers.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/server_collector.dart';

bool isRemmina(String text) =>
    RegExp(r'^\[remmina\]', multiLine: true).hasMatch(text);

/// Liest `.remmina`, eine Datei je Verbindung.
ImportResult importRemmina(ImportFiles files, {String? defaultUser}) {
  final collector = ServerCollector(files, defaultUser);
  final profiles = files.entries.where((file) => isRemmina(file.value));
  if (profiles.isEmpty) throw const ImportException();
  for (final MapEntry(key: path, value: text) in profiles) {
    final values = readIni(text)['remmina']!;
    String at(String name) => values[name] ?? '';
    final name = at('name').isEmpty
        ? baseName(path).replaceFirst(RegExp(r'\.remmina$'), '')
        : at('name');
    if (at('protocol') != 'SSH' && at('protocol') != 'SFTP') {
      collector.note(ImportNoteKind.notSsh, name);
      continue;
    }
    if (at('ssh_proxycommand').isNotEmpty) {
      collector.note(ImportNoteKind.proxy, name);
    }
    final (host, port) = _split(at('server'));
    final (jumpHost, jumpPort) = _split(at('ssh_tunnel_server'));
    collector.add(
      name: name,
      host: host,
      port: port,
      // Bis Version 1.4 hieß das Feld anders.
      user: at('username').isEmpty ? at('ssh_username') : at('username'),
      group: groupName(at('group').split('/')),
      // Ein Punkt heißt: Das Passwort liegt im Schlüsselbund von Linux.
      lockedPassword: at('password').isNotEmpty,
      keyFile: at('ssh_privatekey'),
      jump: at('ssh_tunnel_enabled') == '1'
          ? (host: jumpHost, port: jumpPort, user: at('ssh_tunnel_username'))
          : null,
    );
  }
  return collector.result();
}

/// `Adresse:Port`, IPv6 in eckigen Klammern.
(String host, String? port) _split(String server) {
  final match = RegExp(r'^(?:ssh://)?(?:\[([^\]]+)\]|([^:]+))(?::(\d+))?$')
      .firstMatch(server.trim());
  return match == null ? (server, null) : (match[1] ?? match[2]!, match[3]);
}
