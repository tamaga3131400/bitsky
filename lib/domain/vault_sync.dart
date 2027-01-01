import 'dart:convert';
import 'dart:math';

import 'package:bitsky/domain/models/command.dart';
import 'package:bitsky/domain/models/host_key.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/server_login.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:bitsky/domain/models/sync_document.dart';
import 'package:bitsky/domain/models/vault_data.dart';
import 'package:collection/collection.dart';

/// Übersetzt zwischen dem Tresor dieses Geräts und dem, was alle Geräte
/// gemeinsam haben. Aussehen, Aufteilung und App-Sperre bleiben je Gerät.
extension VaultSync on VaultData {
  /// Alle Einträge, jeder unter einem Namen, der überall gleich ist.
  Map<String, Object?> _entries() {
    final entries = {
      for (final server in servers) 'server/${server.id}': server,
      for (final key in keys) 'key/${key.id}': key,
      for (final MapEntry(key: id, value: login) in logins.entries)
        'login/$id': login,
      for (final key in hostKeys)
        'host/${key.host.toLowerCase()}:${key.port}/${key.type}': key,
      for (final command in commands) 'command/${command.id}': command,
      for (final id in syncPlaces) 'place/$id': true,
      'packs': settings.packs,
    };
    // Nur so sind auch verschachtelte Werte einfache Daten.
    return jsonDecode(jsonEncode(entries)) as Map<String, dynamic>;
  }

  SyncDocument toDocument() {
    final entries = _entries();
    return SyncDocument({
      for (final MapEntry(:key, :value) in entries.entries)
        key: SyncRecord(changes[key] ?? 0, value),
      // Wer eine Zeit hat, aber fehlt, wurde gelöscht.
      for (final MapEntry(:key, value: changed) in changes.entries)
        if (!entries.containsKey(key)) key: SyncRecord(changed, null),
    });
  }

  /// Merkt sich bei allem, was sich gegenüber [before] geändert hat, die Zeit.
  /// Sie ist immer später als die vorige, auch wenn eine Uhr falsch geht.
  VaultData stamped(VaultData before, DateTime now) {
    final old = before._entries();
    final current = _entries();
    const equality = DeepCollectionEquality();
    final changed = {
      for (final key in {...old.keys, ...current.keys})
        if (!equality.equals(old[key], current[key]))
          key: max(now.millisecondsSinceEpoch, (changes[key] ?? 0) + 1),
    };
    return changed.isEmpty ? this : copyWith(changes: {...changes, ...changed});
  }

  /// Übernimmt [document]. Was dort fehlt, ist danach weg, deshalb vorher mit
  /// dem eigenen Stand vereinen.
  VaultData withDocument(SyncDocument document) {
    final values = <String, Map<String, Object>>{};
    for (final MapEntry(:key, value: record) in document.records.entries) {
      final value = record.value;
      if (value == null) continue;
      final split = key.indexOf('/');
      final kind = split < 0 ? key : key.substring(0, split);
      (values[kind] ??= {})[key.substring(split + 1)] = value;
    }
    List<T> read<T>(
      String kind,
      T Function(Map<String, dynamic> json) parse, {
      List<String> order = const [],
    }) {
      final entries = values[kind] ?? const {};
      return [
        // Die Reihenfolge auf diesem Gerät bleibt, Neues kommt dahinter.
        for (final id in {...order.where(entries.containsKey), ...entries.keys})
          parse(entries[id]! as Map<String, dynamic>),
      ];
    }

    final servers = read(
      'server',
      Server.fromJson,
      order: [for (final server in this.servers) server.id],
    );
    final serverIds = {for (final server in servers) server.id};
    final keys = read(
      'key',
      SshKey.fromJson,
      order: [for (final key in this.keys) key.id],
    );
    final keyIds = {for (final key in keys) key.id};
    final logins = {
      for (final MapEntry(key: id, :value)
          in (values['login'] ?? const {}).entries)
        id: ServerLogin.fromJson(value as Map<String, dynamic>),
    };
    final packs = document.records['packs']?.value;
    return copyWith(
      // Ein Gerät kann löschen, worauf ein anderes gerade verweist.
      servers: [
        for (final server in servers)
          if (serverIds.contains(server.jumpId))
            server
          else
            server.copyWith(jumpId: null),
      ],
      keys: keys,
      logins: {
        for (final MapEntry(key: id, value: login) in logins.entries)
          if (serverIds.contains(id) &&
              (login is! KeyLogin || keyIds.contains(login.keyId)))
            id: login,
      },
      hostKeys: read('host', HostKey.fromJson),
      commands: read(
        'command',
        Command.fromJson,
        order: [for (final command in commands) command.id],
      ),
      syncPlaces: [
        for (final id in {...syncPlaces, ...?values['place']?.keys})
          if (serverIds.contains(id) &&
              (values['place']?.containsKey(id) ?? false))
            id,
      ],
      settings: packs is List
          ? settings.copyWith(packs: packs.cast<String>())
          : settings,
      changes: {
        for (final MapEntry(:key, value: record) in document.records.entries)
          if (record.changed > 0) key: record.changed,
      },
    );
  }

  /// Vereint diesen Tresor mit [other] von einem anderen Gerät. Haben beide
  /// nichts gemeinsam, treffen sie sich zum ersten Mal.
  VaultData mergedWith(SyncDocument other) {
    final known = toDocument().records.keys.toSet()..remove('packs');
    return known.any(other.records.containsKey)
        ? withDocument(toDocument().merge(other))
        : joinedWith(other);
  }

  /// Für das erste Zusammentreffen und das Öffnen einer Sicherung: Was hier
  /// gelöscht ist und dort noch steht, kommt zurück, und Server mit gleichem
  /// Ziel erscheinen nicht doppelt.
  VaultData joinedWith(SyncDocument other) {
    final mine = _withoutTwins(other).toDocument();
    return withDocument(
      mine.merge(
        SyncDocument({
          for (final MapEntry(:key, value: record) in other.records.entries)
            key: switch (mine.records[key]) {
              SyncRecord(value: null, :final changed)
                  when record.value != null =>
                SyncRecord(max(record.changed, changed + 1), record.value),
              _ => record,
            },
        }),
      ),
    );
  }

  /// Ersetzt eigene Server, die [other] unter anderer Kennung auch hat.
  VaultData _withoutTwins(SyncDocument other) {
    final theirs = [
      for (final MapEntry(:key, value: record) in other.records.entries)
        if (key.startsWith('server/') && record.value != null)
          Server.fromJson(record.value! as Map<String, dynamic>),
    ];
    final twins = {
      for (final server in servers)
        if (!other.records.containsKey('server/${server.id}'))
          if (theirs.firstWhereOrNull(server.sameTarget) case final twin?)
            server.id: twin.id,
    };
    if (twins.isEmpty) return this;
    return copyWith(
      servers: [
        for (final server in servers)
          if (!twins.containsKey(server.id))
            server.copyWith(jumpId: twins[server.jumpId] ?? server.jumpId),
      ],
      logins: {
        for (final MapEntry(key: id, value: login) in logins.entries)
          // Fehlt dort die Anmeldung, bleibt die eigene.
          if (twins[id] case final twin?)
            if (other.records['login/$twin']?.value == null)
              twin: login
            else
              ...const {}
          else
            id: login,
      },
      syncPlaces: syncPlaces.whereNot(twins.containsKey).toList(),
      changes: {...changes}
        ..removeWhere(
          (key, _) => twins.containsKey(key.substring(key.indexOf('/') + 1)),
        ),
    );
  }
}
