import 'package:bitsky/data/importers/import_helpers.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/server_collector.dart';
import 'package:xml/xml.dart';

final _iniLine = RegExp(r'^([SD]):"([^"]+)"=(.*)$', multiLine: true);

bool isSecureCrt(String text) =>
    text.contains('<VanDyke') ||
    RegExp('^S:"Protocol Name"=', multiLine: true).hasMatch(text);

/// Liest den XML-Export von SecureCRT und einzelne Sitzungen (`.ini`).
ImportResult importSecureCrt(ImportFiles files, {String? defaultUser}) {
  final collector = ServerCollector(files, defaultUser);
  var found = false;
  for (final MapEntry(key: path, value: text) in files.entries) {
    if (!isSecureCrt(text)) continue;
    found = true;
    if (!text.contains('<VanDyke')) {
      final name = baseName(path).replaceFirst(RegExp(r'\.ini$'), '');
      _addSession(collector, name, const [], {
        for (final match in _iniLine.allMatches(text))
          // Zahlen stehen hier sechzehnstellig, im XML nicht.
          match[2]!: match[1] == 'D'
              ? '${int.tryParse(match[3]!.trim(), radix: 16) ?? ''}'
              : match[3]!.trim(),
      });
      continue;
    }
    try {
      for (final key in XmlDocument.parse(text).rootElement.childElements) {
        if (key.getAttribute('name') == 'Sessions') {
          _readKeys(collector, key, const []);
        }
      }
    } on XmlException {
      throw const ImportException();
    }
  }
  if (!found) throw const ImportException();
  return collector.result();
}

void _readKeys(
  ServerCollector collector,
  XmlElement parent,
  List<String> folders,
) {
  for (final key in parent.childElements) {
    if (key.localName != 'key') continue;
    final name = key.getAttribute('name') ?? '';
    final values = {
      for (final value in key.childElements)
        if (value.localName == 'string' || value.localName == 'dword')
          value.getAttribute('name') ?? '': value.innerText.trim(),
    };
    if (values.containsKey('Protocol Name')) {
      _addSession(collector, name, folders, values);
    } else {
      _readKeys(collector, key, [...folders, name]);
    }
  }
}

void _addSession(
  ServerCollector collector,
  String name,
  List<String> folders,
  Map<String, String> values,
) {
  final host = values['Hostname'] ?? '';
  // Die Vorgabe für neue Sitzungen ist kein Server.
  if (name == 'Default' && host.isEmpty) return;
  final protocol = values['Protocol Name'] ?? '';
  if (!protocol.startsWith('SSH') && protocol != 'SFTP') {
    return collector.note(ImportNoteKind.notSsh, name);
  }
  final firewall = values['Firewall Name'] ?? '';
  final jumps = firewall.startsWith('Session:');
  if (!jumps && firewall.isNotEmpty && firewall != 'None') {
    collector.note(ImportNoteKind.proxy, name);
  }
  final keyFile = [
    values['Identity Filename V2'],
    values['Identity Filename'],
  ].nonNulls.firstWhere((path) => path.isNotEmpty, orElse: () => '');
  collector.add(
    name: name,
    host: host,
    port: values['[$protocol] Port'],
    user: values['Username'] ?? '',
    group: groupName(folders),
    lockedPassword: [
      'Password',
      'Password V2',
    ].any((field) => (values[field] ?? '').isNotEmpty),
    // Dahinter steht manchmal noch die Art des Schlüssels.
    keyFile: keyFile.split('::').first,
    jump: jumps
        ? (host: firewall.split(RegExp('[:/]')).last, port: null, user: '')
        : null,
  );
}
