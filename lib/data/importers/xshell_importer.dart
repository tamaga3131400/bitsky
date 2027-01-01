import 'package:bitsky/data/importers/import_helpers.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/server_collector.dart';

bool isXshell(String text) =>
    text.contains('[CONNECTION]') &&
    text.contains('[CONNECTION:AUTHENTICATION]');

/// Liest Sitzungen aus Xshell: einzelne `.xsh` oder den Export `.xts`, der ein
/// ZIP-Archiv mit denselben Dateien ist.
ImportResult importXshell(ImportFiles files, {String? defaultUser}) {
  final collector = ServerCollector(files, defaultUser);
  final sessions = files.entries.where((file) => isXshell(file.value));
  if (sessions.isEmpty) throw const ImportException();
  for (final MapEntry(key: path, value: text) in sessions) {
    final ini = readIni(text);
    final connection = ini['CONNECTION']!;
    final login = ini['CONNECTION:AUTHENTICATION']!;
    final name = baseName(path).replaceFirst(RegExp(r'\.xsh$'), '');
    final protocol = (connection['Protocol'] ?? 'SSH').toUpperCase();
    if (protocol != 'SSH' && protocol != 'SFTP') {
      collector.note(ImportNoteKind.notSsh, name);
      continue;
    }
    if ((ini['CONNECTION:PROXY']?['Proxy'] ?? '').isNotEmpty) {
      collector.note(ImportNoteKind.proxy, name);
    }
    final folders = path.split(RegExp(r'[/\\]'))..removeLast();
    collector.add(
      name: name,
      host: connection['Host'] ?? '',
      port: connection['Port'],
      user: login['UserName'] ?? '',
      group: groupName(folders.skip(folders.indexOf('Sessions') + 1)),
      lockedPassword: (login['Password'] ?? '').isNotEmpty,
      // Nur der Name, den Schlüssel selbst verwaltet Xshell.
      keyFile: login['UserKey'] ?? '',
    );
  }
  return collector.result();
}
