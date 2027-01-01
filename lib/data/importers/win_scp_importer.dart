import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/server_collector.dart';

const _prefix = r'Sessions\';

bool isWinScp(String text) => text.contains('[$_prefix');

/// Liest `WinSCP.ini`. Die Namen der Felder stehen in `SessionData.cpp`.
ImportResult importWinScp(ImportFiles files, {String? defaultUser}) {
  final collector = ServerCollector(files, defaultUser);
  final texts = files.values.where(isWinScp);
  if (texts.isEmpty) throw const ImportException();
  for (final text in texts) {
    for (final MapEntry(key: section, value: values) in readIni(text).entries) {
      if (!section.startsWith(_prefix)) continue;
      String at(String name) => percentDecode(values[name] ?? '');
      final path = percentDecode(section.substring(_prefix.length)).split('/');
      final name = path.removeLast();
      if (name == 'Default Settings') continue;
      // 0 bis 2 sind SCP und SFTP, danach FTP, WebDAV und S3. WinSCP schreibt
      // nur, was von der Vorgabe SFTP abweicht.
      if ((int.tryParse(at('FSProtocol')) ?? 1) > 2) {
        collector.note(ImportNoteKind.notSsh, name);
        continue;
      }
      if ((int.tryParse(at('ProxyMethod')) ?? 0) > 0) {
        collector.note(ImportNoteKind.proxy, name);
      }
      collector.add(
        name: name,
        host: at('HostName'),
        port: at('PortNumber'),
        user: at('UserName'),
        group: groupName(path),
        lockedPassword: at('Password').isNotEmpty,
        keyFile: at('PublicKeyFile'),
        jump: at('Tunnel') == '1'
            ? (
                host: at('TunnelHostName'),
                port: at('TunnelPortNumber'),
                user: at('TunnelUserName'),
              )
            : null,
      );
    }
  }
  return collector.result();
}
