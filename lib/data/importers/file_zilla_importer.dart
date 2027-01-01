import 'dart:convert';

import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/server_collector.dart';
import 'package:xml/xml.dart';

bool isFileZilla(String text) => text.contains('<FileZilla3');

/// Liest `sitemanager.xml` und den Export aus FileZilla. Nur SFTP läuft über
/// SSH.
ImportResult importFileZilla(ImportFiles files, {String? defaultUser}) {
  final collector = ServerCollector(files, defaultUser);
  final texts = files.values.where(isFileZilla);
  if (texts.isEmpty) throw const ImportException();
  for (final text in texts) {
    try {
      final root = XmlDocument.parse(text).rootElement;
      for (final servers in root.findElements('Servers')) {
        _readFolder(collector, servers, const []);
      }
    } on XmlException {
      throw const ImportException();
    }
  }
  return collector.result();
}

void _readFolder(
  ServerCollector collector,
  XmlElement parent,
  List<String> folders,
) {
  for (final element in parent.childElements) {
    if (element.localName == 'Folder') {
      _readFolder(collector, element, [...folders, _ownText(element)]);
    }
    if (element.localName != 'Server') continue;
    String at(String name) => element.getElement(name)?.innerText.trim() ?? '';
    final name = at('Name').isEmpty ? _ownText(element) : at('Name');
    if (at('Protocol') != '1') {
      collector.note(ImportNoteKind.notSsh, name.isEmpty ? at('Host') : name);
      continue;
    }
    final (password, locked) = _password(element.getElement('Pass'));
    collector.add(
      name: name,
      host: at('Host'),
      port: at('Port'),
      user: at('User'),
      group: groupName(folders),
      password: password,
      lockedPassword: locked,
      keyFile: at('Keyfile'),
    );
  }
}

/// Der Name eines Ordners steht als Text zwischen seinen Einträgen.
String _ownText(XmlElement element) =>
    element.children.whereType<XmlText>().map((t) => t.value).join().trim();

/// Ohne Hauptpasswort ist das Passwort nur anders geschrieben, mit einem steht
/// `crypt` da.
(String? password, bool locked) _password(XmlElement? element) {
  final text = element?.innerText.trim() ?? '';
  if (text.isEmpty) return (null, false);
  switch (element!.getAttribute('encoding')) {
    case null:
      return (text, false);
    case 'base64':
      try {
        return (utf8.decode(base64Decode(text)), false);
      } on FormatException {
        return (null, true);
      }
    default:
      return (null, true);
  }
}
