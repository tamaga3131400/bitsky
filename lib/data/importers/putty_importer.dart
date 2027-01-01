import 'package:bitsky/data/importers/import_helpers.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/server_collector.dart';
import 'package:bitsky/domain/models/port_rule.dart';

final _section = RegExp(
  r'\\(?:SimonTatham\\PuTTY|9bis\.com\\KiTTY)\\Sessions\\(.+)$',
  caseSensitive: false,
);
final _unixSession = RegExp('^HostName=', multiLine: true);

/// Ob [text] aus PuTTY oder KiTTY stammt: aus dem Windows-Export oder eine
/// Datei aus `~/.putty/sessions`.
bool isPutty(String text) =>
    RegExp(r'\\(PuTTY|KiTTY)\\Sessions', caseSensitive: false).hasMatch(text) ||
    (_unixSession.hasMatch(text) &&
        RegExp('^PortNumber=', multiLine: true).hasMatch(text) &&
        !text.contains('[Sessions'));

/// Liest Sitzungen aus PuTTY und KiTTY. Schlüssel (`.ppk`) dürfen mit in der
/// Auswahl sein.
ImportResult importPutty(ImportFiles files, {String? defaultUser}) {
  final collector = ServerCollector(files, defaultUser);
  var found = false;
  for (final MapEntry(key: path, value: text) in files.entries) {
    if (!isPutty(text)) continue;
    found = true;
    if (_unixSession.hasMatch(text)) {
      _addSession(collector, percentDecode(baseName(path)), readIni(text)['']!);
      continue;
    }
    for (final MapEntry(key: section, value: values) in readIni(text).entries) {
      final name = _section.firstMatch(section)?[1];
      if (name == null) continue;
      _addSession(collector, percentDecode(name), {
        for (final MapEntry(:key, :value) in values.entries)
          _unquote(key): _registryValue(value),
      });
    }
  }
  if (!found) throw const ImportException();
  return collector.result();
}

void _addSession(
  ServerCollector collector,
  String name,
  Map<String, String> values,
) {
  final target = values['HostName'] ?? '';
  // Die Vorgaben für neue Sitzungen sind kein Server.
  if (name == 'Default Settings' && target.isEmpty) return;
  if ((values['Protocol'] ?? 'ssh').toLowerCase() != 'ssh') {
    return collector.note(ImportNoteKind.notSsh, name);
  }
  final at = target.lastIndexOf('@');
  final proxy = int.tryParse(values['ProxyMethod'] ?? '') ?? 0;
  // 6 ist „über einen anderen SSH-Server“, davor kommen SOCKS, HTTP und Telnet.
  final jumps = proxy == 6;
  if (proxy > 0 && !jumps) collector.note(ImportNoteKind.proxy, name);
  final forwards = values['PortForwardings'] ?? '';
  // Ordner kennt nur KiTTY.
  final folder = percentDecode(values['Folder'] ?? '');
  collector.add(
    name: name,
    host: target.substring(at + 1),
    port: values['PortNumber'],
    user: at > 0 ? target.substring(0, at) : values['UserName'] ?? '',
    group: folder == 'Default' ? '' : folder,
    keyFile: values['PublicKeyFile'] ?? '',
    jump: jumps
        ? (
            host: values['ProxyHost'] ?? '',
            port: values['ProxyPort'],
            user: values['ProxyUsername'] ?? '',
          )
        : null,
    ports: [
      for (final forward in forwards.split(','))
        if (forward.trim().isNotEmpty) _forward(forward.trim()),
    ],
  );
}

/// `L8080=localhost:80`, davor eine 4 oder 6 und eine Adresse möglich.
PortRule? _forward(String text) {
  final match = RegExp(
    r'^[46]?L(?:.*:)?(\d+)[=\t](?:\[([^\]]+)\]|([^:]+)):(\d+)$',
  ).firstMatch(text);
  if (match == null) return null;
  return portRule(
    localPort: match[1],
    host: match[2] ?? match[3],
    port: match[4],
  );
}

String _registryValue(String value) => value.startsWith('dword:')
    ? '${int.tryParse(value.substring(6), radix: 16) ?? ''}'
    : _unquote(value);

String _unquote(String text) =>
    text.length > 1 && text.startsWith('"') && text.endsWith('"')
    ? text
          .substring(1, text.length - 1)
          .replaceAllMapped(RegExp(r'\\(.)'), (match) => match[1]!)
    : text;
