import 'package:bitsky/data/services/vault_storage.dart';
import 'package:bitsky/domain/models/app_settings.dart';
import 'package:bitsky/domain/models/command.dart';
import 'package:bitsky/domain/models/host_key.dart';
import 'package:bitsky/domain/models/port_rule.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/server_login.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:bitsky/domain/models/sync_document.dart';
import 'package:bitsky/domain/models/sync_key.dart';
import 'package:bitsky/domain/models/vault_data.dart';
import 'package:bitsky/domain/vault_sync.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'vault_repository.g.dart';

// Ein nicht lesbarer Tresor wird durch Wiederholen nicht lesbar.
Duration? _noRetry(int count, Object error) => null;

/// Einzige Quelle für Server, Schlüssel und Einstellungen. Jede Änderung wird
/// sofort gespeichert.
@Riverpod(keepAlive: true, retry: _noRetry)
class VaultRepository extends _$VaultRepository {
  Future<void> _queue = Future.value();

  @override
  Future<VaultData> build() => ref.watch(vaultStorageProvider).load();

  /// Speichert nacheinander, damit keine Änderung eine andere überschreibt.
  /// Mit [local] kommt die Änderung von diesem Gerät und erhält eine Zeit.
  Future<void> _change(
    VaultData Function(VaultData data) change, {
    bool local = true,
  }) {
    Future<void> run() async {
      // Ließ sich der Tresor nicht öffnen, endet es hier mit dem Fehler.
      final before = await future;
      final changed = change(before);
      final next = local ? changed.stamped(before, DateTime.now()) : changed;
      if (next == before) return;
      await ref.read(vaultStorageProvider).save(next);
      state = AsyncData(next);
    }

    // Ein früherer Fehler gehört dem früheren Aufrufer.
    return _queue = _queue.then((_) => run(), onError: (_) => run());
  }

  /// Legt [server] an oder ersetzt ihn. Mit [login] `null` ist nichts
  /// gespeichert, und die App fragt beim Verbinden.
  Future<void> saveServer(Server server, ServerLogin? login) => _change(
    (data) => data.copyWith(
      servers: _replaceOrAdd(data.servers, server, (s) => s.id == server.id),
      logins: {...data.logins, server.id: ?login}
        ..removeWhere((id, _) => id == server.id && login == null),
    ),
  );

  Future<void> deleteServer(String id) => _change((data) {
    final server = data.serverById(id);
    if (server == null) return data;
    final servers = [
      for (final other in data.servers)
        if (other.id != id)
          if (other.jumpId == id) other.copyWith(jumpId: null) else other,
    ];
    final hostStillUsed = servers.any(
      (s) =>
          s.host.toLowerCase() == server.host.toLowerCase() &&
          s.port == server.port,
    );
    return data.copyWith(
      servers: servers,
      logins: {...data.logins}..remove(id),
      syncPlaces: data.syncPlaces.where((place) => place != id).toList(),
      hostKeys: hostStillUsed
          ? data.hostKeys
          : _withoutHost(data.hostKeys, server.host, server.port),
    );
  });

  Future<void> savePort(String serverId, PortRule rule) => _changeServer(
    serverId,
    (server) => server.copyWith(
      ports: _replaceOrAdd(server.ports, rule, (r) => r.id == rule.id),
    ),
  );

  Future<void> deletePort(String serverId, String ruleId) => _changeServer(
    serverId,
    (server) => server.copyWith(
      ports: server.ports.where((r) => r.id != ruleId).toList(),
    ),
  );

  Future<void> _changeServer(
    String id,
    Server Function(Server server) change,
  ) => _change(
    (data) => data.copyWith(
      servers: [
        for (final server in data.servers)
          if (server.id == id) change(server) else server,
      ],
    ),
  );

  Future<void> setLogin(String serverId, ServerLogin login) => _change(
    (data) => data.copyWith(logins: {...data.logins, serverId: login}),
  );

  Future<void> saveKey(SshKey key) => _change(
    (data) => data.copyWith(
      keys: _replaceOrAdd(data.keys, key, (k) => k.id == key.id),
    ),
  );

  /// Server, die den Schlüssel benutzt haben, bleiben ohne Anmeldung.
  Future<void> deleteKey(String id) => _change(
    (data) => data.copyWith(
      keys: data.keys.where((k) => k.id != id).toList(),
      logins: {...data.logins}
        ..removeWhere((_, login) => login is KeyLogin && login.keyId == id),
    ),
  );

  Future<void> trustHostKey(HostKey key) => _change(
    (data) => data.copyWith(hostKeys: _addHostKey(data.hostKeys, key)),
  );

  Future<void> forgetHostKeys(String host, int port) => _change(
    (data) => data.copyWith(hostKeys: _withoutHost(data.hostKeys, host, port)),
  );

  Future<void> saveCommand(Command command) => _change(
    (data) => data.copyWith(
      commands: _replaceOrAdd(
        data.commands,
        command,
        (c) => c.id == command.id,
      ),
    ),
  );

  Future<void> deleteCommand(String id) => _change(
    (data) => data.copyWith(
      commands: data.commands.where((c) => c.id != id).toList(),
    ),
  );

  Future<void> saveSettings(AppSettings settings) =>
      _change((data) => data.copyWith(settings: settings));

  /// Vereint die Daten mit dem Stand eines Speicherorts.
  Future<void> merge(SyncDocument document) =>
      _change((data) => data.mergedWith(document), local: false);

  /// Vereint die Daten mit einer Sicherung. Gibt es hier noch kein
  /// Hauptpasswort, gilt ab jetzt das der Sicherung.
  Future<void> restore(SyncDocument document, SyncKey key) => _change(
    (data) => data
        .joinedWith(document)
        .copyWith(syncKeys: {...data.syncKeys, key}.toList()),
    local: false,
  );

  /// Der neue Schlüssel gilt ab jetzt, die früheren öffnen noch alte Dateien.
  Future<void> useSyncKey(SyncKey key) =>
      _change((data) => _withKey(data, key));

  static VaultData _withKey(VaultData data, SyncKey key) => data.copyWith(
    syncKeys: [key, ...data.syncKeys.where((old) => old != key)],
  );

  Future<void> addSyncPlace(String serverId) => _change(
    (data) =>
        data.copyWith(syncPlaces: {...data.syncPlaces, serverId}.toList()),
  );

  Future<void> removeSyncPlace(String serverId) => _change(
    (data) => data.copyWith(
      syncPlaces: data.syncPlaces.where((id) => id != serverId).toList(),
    ),
  );

  Future<void> noteBackup(DateTime time) =>
      _change((data) => data.copyWith(lastBackup: time.millisecondsSinceEpoch));

  /// Übernimmt alles aus einem Import in einem Schritt. Vorhandene [servers]
  /// werden ersetzt.
  Future<void> addAll({
    required List<Server> servers,
    required List<SshKey> keys,
    required Map<String, ServerLogin> logins,
    required List<HostKey> hostKeys,
  }) => _change(
    (data) => data.copyWith(
      servers: servers.fold(
        data.servers,
        (all, server) => _replaceOrAdd(all, server, (s) => s.id == server.id),
      ),
      keys: [...data.keys, ...keys],
      logins: {...data.logins, ...logins},
      // Ein eigener, schon bestätigter Eintrag geht immer vor.
      hostKeys: [
        ...data.hostKeys,
        for (final key in hostKeys)
          if (data.hostKeysOf(key.host, key.port).isEmpty) key,
      ],
    ),
  );

  /// Beginnt mit einem leeren Tresor. Der alte bleibt als Datei liegen.
  Future<void> startOver() async {
    await ref.read(vaultStorageProvider).setAside();
    ref.invalidateSelf();
    await future;
  }

  static List<T> _replaceOrAdd<T>(
    List<T> items,
    T item,
    bool Function(T item) matches,
  ) => items.any(matches)
      ? [
          for (final old in items)
            if (matches(old)) item else old,
        ]
      : [...items, item];

  static List<HostKey> _addHostKey(List<HostKey> keys, HostKey key) => [
    for (final old in keys)
      if (!(old.isFor(key.host, key.port) && old.type == key.type)) old,
    key,
  ];

  static List<HostKey> _withoutHost(
    List<HostKey> keys,
    String host,
    int port,
  ) => keys.where((k) => !k.isFor(host, port)).toList();
}

@Riverpod(keepAlive: true, retry: _noRetry)
Future<List<Server>> servers(Ref ref) =>
    ref.watch(vaultRepositoryProvider.selectAsync((data) => data.servers));
