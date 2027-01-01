import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/server_collector.dart';

bool isMobaXterm(String text) =>
    RegExp(r'^\[Bookmarks(_\d+)?\]', multiLine: true).hasMatch(text);

/// Liest `.mxtsessions` und `MobaXterm.ini`. Der Aufbau ist hier beschrieben:
/// https://gist.github.com/Ruzgfpegk/ab597838e4abbe8de30d7224afd062ea
ImportResult importMobaXterm(ImportFiles files, {String? defaultUser}) {
  final collector = ServerCollector(files, defaultUser);
  final texts = files.values.where(isMobaXterm);
  if (texts.isEmpty) throw const ImportException();
  for (final text in texts) {
    for (final MapEntry(key: section, value: values) in readIni(text).entries) {
      if (!section.startsWith('Bookmarks')) continue;
      final group = groupName((values['SubRep'] ?? '').split(r'\'));
      for (final MapEntry(key: name, :value) in values.entries) {
        final session = RegExp(r'^[^#]*#\d+#([^#]*)').firstMatch(value)?[1];
        if (session == null) continue;
        _addSession(collector, _plain(name), group, session.split('%'));
      }
    }
  }
  return collector.result();
}

void _addSession(
  ServerCollector collector,
  String name,
  String group,
  List<String> fields,
) {
  String at(int index) =>
      index < fields.length ? _plain(fields[index]).trim() : '';
  final type = at(0);
  if (type != '0' && type != '7') {
    return collector.note(ImportNoteKind.notSsh, name);
  }
  final ssh = type == '0';
  // `<default>` und `[Name der Zugangsdaten]` stehen nicht in der Datei.
  final user = RegExp(r'^[<\[]').hasMatch(at(3)) ? '' : at(3);
  final gateways = at(8).split('|');
  if (ssh && gateways.length > 1) {
    collector.note(ImportNoteKind.jumpHost, name);
  }
  final proxy = at(ssh ? 19 : 10);
  if (proxy.isNotEmpty && proxy != '0') {
    collector.note(ImportNoteKind.proxy, name);
  }
  collector.add(
    name: name,
    host: at(1),
    port: at(2),
    user: user,
    group: group,
    keyFile: at(ssh ? 14 : 9),
    jump: ssh && gateways.length == 1
        ? (host: gateways.single, port: at(9), user: at(10))
        : null,
  );
}

/// MobaXterm ersetzt seine Trennzeichen durch Wörter.
String _plain(String text) => text
    .replaceAll('__PTVIRG__', ';')
    .replaceAll('__DIEZE__', '#')
    .replaceAll('__PERCENT__', '%')
    .replaceAll('__DBLQUO__', '"')
    .replaceAll('__PIPE__', '|');
