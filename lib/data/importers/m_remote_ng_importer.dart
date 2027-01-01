import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/server_collector.dart';
import 'package:xml/xml.dart';

bool isMRemoteNg(String text) =>
    RegExp(r'<(\w+:)?Connections\s[^>]*ConfVersion=').hasMatch(text);

/// Liest `confCons.xml`. Passwörter stehen dort immer verschlüsselt.
ImportResult importMRemoteNg(ImportFiles files, {String? defaultUser}) {
  final collector = ServerCollector(files, defaultUser);
  final texts = files.values.where(isMRemoteNg);
  if (texts.isEmpty) throw const ImportException();
  for (final text in texts) {
    final XmlElement root;
    try {
      root = XmlDocument.parse(text).rootElement;
    } on XmlException {
      throw const ImportException();
    }
    if (root.getAttribute('FullFileEncryption')?.toLowerCase() == 'true') {
      collector.note(ImportNoteKind.fileEncrypted, 'mRemoteNG');
      continue;
    }
    _readNodes(collector, root, const [], (_) => '');
  }
  return collector.result();
}

void _readNodes(
  ServerCollector collector,
  XmlElement parent,
  List<String> folders,
  String Function(String name) inherited,
) {
  for (final node in parent.childElements) {
    if (node.localName != 'Node') continue;
    // Was geerbt ist, steht beim Ordner darüber.
    String at(String name) =>
        node.getAttribute('Inherit$name')?.toLowerCase() == 'true'
        ? inherited(name)
        : node.getAttribute(name) ?? '';
    final name = node.getAttribute('Name') ?? '';
    if (node.getAttribute('Type') == 'Container') {
      _readNodes(collector, node, [...folders, name], at);
      continue;
    }
    if (!at('Protocol').startsWith('SSH')) {
      collector.note(ImportNoteKind.notSsh, name);
      continue;
    }
    final tunnel = at('SSHTunnelConnectionName');
    collector.add(
      name: name,
      host: node.getAttribute('Hostname') ?? '',
      port: at('Port'),
      user: at('Username'),
      group: groupName(folders),
      lockedPassword: at('Password').isNotEmpty,
      jump: tunnel.isEmpty ? null : (host: tunnel, port: null, user: ''),
    );
  }
}
