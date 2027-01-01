import 'dart:convert';

import 'package:bitsky/data/importers/import_helpers.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/server_collector.dart';

typedef _Json = Map<String, dynamic>;

/// Ob [text] Lesezeichen aus electerm enthält: die Liste allein oder zusammen
/// mit den Gruppen.
bool isElecterm(String text) => _bookmarks(text) != null;

List<_Json>? _bookmarks(String text) {
  final json = _decode(text);
  final list = json is _Json ? json['bookmarks'] : json;
  if (list is! List) return null;
  final bookmarks = list.whereType<_Json>().toList();
  return bookmarks.any((b) => b.containsKey('host') && b.containsKey('id'))
      ? bookmarks
      : null;
}

Object? _decode(String text) {
  try {
    return jsonDecode(text);
  } on FormatException {
    return null;
  }
}

/// Liest den Export der Lesezeichen aus electerm.
ImportResult importElecterm(ImportFiles files, {String? defaultUser}) {
  final collector = ServerCollector(files, defaultUser);
  final texts = files.values.where(isElecterm);
  if (texts.isEmpty) throw const ImportException();
  for (final text in texts) {
    final json = _decode(text);
    final groups = json is _Json
        ? _groups(json['bookmarkGroups'])
        : const <Object?, String>{};
    for (final bookmark in _bookmarks(text)!) {
      _addBookmark(collector, bookmark, groups[bookmark['id']] ?? '');
    }
  }
  return collector.result();
}

void _addBookmark(ServerCollector collector, _Json bookmark, String group) {
  String at(String name) => '${bookmark[name] ?? ''}';
  final name = at('title').isEmpty ? at('host') : at('title');
  if (at('type').isNotEmpty && at('type') != 'ssh') {
    return collector.note(ImportNoteKind.notSsh, name);
  }
  if (at('proxy').isNotEmpty) collector.note(ImportNoteKind.proxy, name);
  final hops = bookmark['hasHopping'] == true
      ? _list(bookmark['connectionHoppings'])
      : const <_Json>[];
  if (hops.length > 1) collector.note(ImportNoteKind.jumpHost, name);
  final usesPassword = at('authType') == 'password';
  collector.add(
    name: name,
    host: at('host'),
    port: bookmark['port'],
    user: at('username'),
    group: group,
    password: at('password'),
    pem: usesPassword ? null : at('privateKey'),
    keyFile: usesPassword ? '' : at('privateKeyPath'),
    passphrase: at('passphrase').isEmpty ? null : at('passphrase'),
    jump: hops.length == 1
        ? (
            host: '${hops.single['host'] ?? ''}',
            port: hops.single['port'],
            user: '${hops.single['username'] ?? ''}',
          )
        : null,
    ports: [
      for (final tunnel in _list(bookmark['sshTunnels']))
        // Nur diese Richtung macht einen Dienst des Servers hier erreichbar.
        if (tunnel['sshTunnel'] == 'forwardLocalToRemote')
          portRule(
            localPort: tunnel['sshTunnelLocalPort'],
            host: tunnel['sshTunnelRemoteHost'],
            port: tunnel['sshTunnelRemotePort'],
            name: tunnel['name'],
          )
        else
          null,
    ],
  );
}

/// Der Name der Gruppe zu jedem Lesezeichen, mit den Gruppen darüber.
Map<Object?, String> _groups(Object? value) {
  final groups = _list(value);
  final parents = <Object?, _Json>{
    for (final group in groups)
      for (final id in group['bookmarkGroupIds'] as List? ?? const [])
        id: group,
  };
  String path(_Json group) {
    final names = <String>[];
    final seen = <Object?>{};
    _Json? current = group;
    while (current != null && seen.add(current['id'])) {
      // Die Gruppe für alles Übrige hat keinen eigenen Namen.
      if (current['id'] != 'default') names.insert(0, '${current['title']}');
      current = parents[current['id']];
    }
    return groupName(names);
  }

  return {
    for (final group in groups)
      for (final id in group['bookmarkIds'] as List? ?? const [])
        id: path(group),
  };
}

List<_Json> _list(Object? value) =>
    value is List ? value.whereType<_Json>().toList() : const [];
