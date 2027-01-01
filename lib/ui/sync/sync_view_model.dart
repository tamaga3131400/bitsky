import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/data/services/device_files.dart';
import 'package:bitsky/data/services/remote_files.dart';
import 'package:bitsky/data/services/ssh_service.dart';
import 'package:bitsky/data/services/sync_folder.dart';
import 'package:bitsky/data/services/vault_crypto.dart';
import 'package:bitsky/domain/models/host_key.dart';
import 'package:bitsky/domain/models/sync_document.dart';
import 'package:bitsky/domain/models/vault_data.dart';
import 'package:bitsky/domain/vault_sync.dart';
import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sync_view_model.freezed.dart';
part 'sync_view_model.g.dart';

enum SyncProblem {
  unreachable,
  authFailed,

  /// Für diesen Server ist keine Anmeldung gespeichert.
  noLogin,

  /// Der Server hat sich noch nie ausgewiesen, der Mensch muss ihm vertrauen.
  hostKeyUnknown,
  hostKeyChanged,

  /// Kein SFTP, kein Platz oder keine Rechte.
  noFiles,

  /// Dort gilt ein anderes Hauptpasswort.
  passwordNeeded,

  /// Die Datei stammt von einer neueren App.
  newerApp,
  damaged,
  other,
}

@freezed
sealed class PlaceStatus with _$PlaceStatus {
  const factory waiting() = PlaceWaiting;
  const factory running() = PlaceRunning;
  const factory done(DateTime at) = PlaceDone;
  const factory failed(
    SyncProblem problem, {
    @Default('') String detail,

    /// Nur bei [SyncProblem.hostKeyUnknown].
    HostKey? hostKey,
  }) = PlaceFailed;
}

/// Gleicht diesen Tresor mit allen Speicherorten ab: beim Start, nach jeder
/// Änderung, beim Zurückkehren in die App und dazwischen regelmäßig.
///
/// Der Zustand hält je Server-ID fest, wie es dort zuletzt aussah.
@Riverpod(keepAlive: true)
class SyncViewModel extends _$SyncViewModel {
  /// So lange wartet die App nach einer Änderung, falls noch mehr kommen.
  static const _pause = Duration(seconds: 3);
  static const _interval = Duration(minutes: 15);
  static const _timeout = Duration(seconds: 60);

  /// Am Mac kehrt man ständig in die App zurück, das löst nicht jedes Mal
  /// eine Anmeldung aus.
  static const _rest = Duration(minutes: 2);

  Timer? _soon;
  Timer? _regular;
  Future<void>? _run;
  bool _again = false;

  /// Woran ein Speicherort gescheitert ist und was sich erst ändern muss,
  /// bevor es sich von selbst wieder lohnt. Wiederholte falsche Anmeldungen
  /// würden den Menschen auf dem Server aussperren.
  final _blocked = <String, Object>{};

  /// Der eigene Stand beim letzten Durchlauf, auch wenn der gescheitert ist.
  /// Erst eine Änderung löst den nächsten aus.
  SyncDocument? _attempted;
  DateTime? _lastRun;

  /// Was an jedem Ort zuletzt stand.
  final _stored = <String, SyncDocument>{};

  /// Die Datei, zu der das Hauptpasswort fehlt.
  final _locked = <String, Uint8List>{};

  @override
  Map<String, PlaceStatus> build() {
    ref
      ..onDispose(() {
        _soon?.cancel();
        _regular?.cancel();
      })
      ..listen(vaultRepositoryProvider, fireImmediately: true, (_, next) {
        if (next.value case final vault?) _onVault(vault);
      });
    return const {};
  }

  void _onVault(VaultData vault) {
    final active = vault.syncPlaces.isNotEmpty && vault.syncKeys.isNotEmpty;
    if (!active) {
      _soon?.cancel();
      _regular?.cancel();
      _regular = null;
      return;
    }
    _regular ??= Timer.periodic(_interval, (_) => unawaited(sync()));
    if (_run != null || vault.toDocument() == _attempted) return;
    _soon?.cancel();
    _soon = Timer(_pause, () => unawaited(sync()));
  }

  /// Ob an diesem Ort alles steht oder gerade nichts zu machen ist.
  bool _isSettled(String id, VaultData vault, SyncDocument document) =>
      _blocked[id] == _condition(id, vault) && _blocked[id] != null ||
      _stored[id] == document;

  /// Was über eine Anmeldung entscheidet. Ändert es sich, lohnt ein Versuch.
  static Object _condition(String id, VaultData vault) {
    final server = vault.serverById(id);
    return DeepList([
      vault.syncKeys.firstOrNull,
      if (server != null)
        for (final hop in vault.routeTo(server)) ...[
          hop.host,
          hop.port,
          hop.user,
          vault.credentialFor(hop.id),
          ...vault.hostKeysOf(hop.host, hop.port),
        ],
    ]);
  }

  /// Beim Verlassen der App: Was noch wartet, soll sofort hinaus.
  void flush() {
    if (_soon?.isActive ?? false) unawaited(sync());
  }

  /// Beim Zurückkehren in die App.
  void onResume() {
    final last = _lastRun;
    if (last == null || DateTime.now().difference(last) < _rest) return;
    unawaited(sync());
  }

  /// Gleicht jetzt ab. Mit [manual] auch dort, wo es zuletzt gescheitert ist.
  Future<void> sync({bool manual = false}) {
    _soon?.cancel();
    if (manual) _blocked.clear();
    if (_run case final run?) {
      _again = true;
      return run;
    }
    return _run = _syncAll().whenComplete(() {
      _run = null;
      if (!ref.mounted) return;
      // Was ganz am Ende noch dazukam, geht sonst unter.
      if (ref.read(vaultRepositoryProvider).value case final vault?) {
        _onVault(vault);
      }
    });
  }

  Future<void> _syncAll() async {
    _lastRun = DateTime.now();
    // Bringt ein späterer Ort etwas Neues, braucht es auch der erste noch.
    for (var round = 0; round < 3 && ref.mounted; round++) {
      _again = false;
      final vault = await ref.read(vaultRepositoryProvider.future);
      if (vault.syncKeys.isEmpty || !ref.mounted) return;
      state = {
        for (final id in vault.syncPlaces)
          id: state[id] ?? const PlaceStatus.waiting(),
      };
      for (final id in vault.syncPlaces) {
        if (!ref.mounted) return;
        await _syncPlace(id, isRepeat: round > 0);
      }
      if (!ref.mounted) return;
      final now = await ref.read(vaultRepositoryProvider.future);
      final document = _attempted = now.toDocument();
      if (!_again && now.syncPlaces.every((id) => _isDone(id, now, document))) {
        return;
      }
    }
  }

  bool _isDone(String id, VaultData vault, SyncDocument document) =>
      _isSettled(id, vault, document) || state[id] is PlaceFailed;

  void _set(String id, PlaceStatus status) {
    if (ref.mounted) state = {...state, id: status};
  }

  Future<void> _syncPlace(String id, {required bool isRepeat}) async {
    final vault = await ref.read(vaultRepositoryProvider.future);
    final server = vault.serverById(id);
    if (server == null) return;
    final condition = _condition(id, vault);
    if (_blocked[id] == condition) return;
    if (isRepeat && _isDone(id, vault, vault.toDocument())) return;
    _blocked.remove(id);

    void fail(SyncProblem problem, {String detail = '', HostKey? hostKey}) {
      // Nur bei diesen hilft es, einfach später noch einmal zu versuchen.
      const passing = {
        SyncProblem.unreachable,
        SyncProblem.noFiles,
        SyncProblem.other,
      };
      if (!passing.contains(problem)) _blocked[id] = condition;
      _set(id, PlaceStatus.failed(problem, detail: detail, hostKey: hostKey));
    }

    final route = <SshHop>[];
    for (final hop in vault.routeTo(server)) {
      final credential = vault.credentialFor(hop.id);
      if (credential == null) return fail(SyncProblem.noLogin);
      route.add(
        SshHop(
          hop,
          credential,
          knownKeyTypes: {
            for (final key in vault.hostKeysOf(hop.host, hop.port)) key.type,
          },
        ),
      );
    }

    _set(id, const PlaceStatus.running());
    HostKey? unknown;
    RemoteFiles? files;
    try {
      files = await ref
          .read(sshServiceProvider)
          .openFiles(
            route,
            verifyHostKey: (key) {
              final status = vault.check(key);
              if (status == HostKeyStatus.unknown) unknown = key;
              return status == HostKeyStatus.known;
            },
          );
      final problem = await _exchange(id, files).timeout(_timeout);
      if (problem != null) return fail(problem);
      _set(id, PlaceStatus.done(DateTime.now()));
    } on SshException catch (e) {
      fail(
        switch (e.failure) {
          SshFailure.hostKeyRejected when unknown != null =>
            SyncProblem.hostKeyUnknown,
          SshFailure.hostKeyRejected => SyncProblem.hostKeyChanged,
          SshFailure.authFailed ||
          SshFailure.badKey ||
          SshFailure.passphraseNeeded ||
          SshFailure.wrongPassphrase => SyncProblem.authFailed,
          SshFailure.unreachable ||
          SshFailure.interrupted => SyncProblem.unreachable,
          SshFailure.forwardingDenied || SshFailure.other => SyncProblem.other,
        },
        detail: e.detail,
        hostKey: unknown,
      );
    } on FileException catch (e) {
      fail(
        e.failure == FileFailure.lost
            ? SyncProblem.unreachable
            : SyncProblem.noFiles,
        detail: e.detail,
      );
    } on TimeoutException {
      fail(SyncProblem.unreachable);
    } on Object catch (e) {
      fail(SyncProblem.other, detail: '$e');
    } finally {
      // Ohne Netz kann das Schließen lange dauern.
      if (files != null) unawaited(files.close().catchError((_) {}));
    }
  }

  /// Holt den Stand des Speicherorts, vereint ihn mit dem eigenen und legt das
  /// Ergebnis ab. Eine Datei, die sich nicht öffnen lässt, bleibt unberührt.
  Future<SyncProblem?> _exchange(String id, RemoteFiles files) async {
    final crypto = await ref.read(vaultCryptoProvider.future);
    final repository = ref.read(vaultRepositoryProvider.notifier);
    final folder = await SyncFolder.open(files);
    const equality = ListEquality<int>();
    for (var attempt = 0; attempt < 5; attempt++) {
      final sealed = await folder.read();
      var vault = await ref.read(vaultRepositoryProvider.future);
      final current = vault.syncKeys.first;
      var key = current;
      SyncDocument? theirs;
      if (sealed != null) {
        final SyncDocument document;
        try {
          final match = vault.syncKeys.firstWhereOrNull(
            (key) => crypto.matches(sealed, key),
          );
          if (match == null) {
            _locked[id] = sealed;
            return SyncProblem.passwordNeeded;
          }
          key = match;
          document = SyncDocument.parse(
            utf8.decode(crypto.open(sealed, match)),
          );
        } on VaultOpenException {
          return SyncProblem.damaged;
        } on FormatException {
          return SyncProblem.damaged;
        } on SyncVersionException {
          return SyncProblem.newerApp;
        }
        theirs = document;
        await repository.merge(document);
        vault = await ref.read(vaultRepositoryProvider.future);
      }
      final mine = vault.toDocument();
      final target = theirs == null ? mine : mine.merge(theirs);
      if (target == theirs && key == current) {
        _stored[id] = mine;
        return null;
      }
      // Kam inzwischen ein anderes Gerät dazwischen, von vorn.
      if (!equality.equals(await folder.read(), sealed)) continue;
      final file = crypto.seal(utf8.encode(target.encode()), current);
      await folder.write(
        file,
        previous: sealed,
        forgetOld: key != current,
        now: DateTime.now(),
      );
      // Hat ein anderes Gerät im selben Augenblick geschrieben, fehlt dort
      // jetzt einer der beiden Stände.
      if (!equality.equals(await folder.read(), file)) continue;
      _stored[id] = mine;
      return null;
    }
    return SyncProblem.other;
  }

  /// Legt das Hauptpasswort fest oder ändert es.
  Future<void> setPassword(String password) async {
    final crypto = await ref.read(vaultCryptoProvider.future);
    final key = await crypto.newSyncKey(password);
    await ref.read(vaultRepositoryProvider.notifier).useSyncKey(key);
    // Der Dialog soll nicht auf einen Server warten, der nicht antwortet.
    unawaited(sync(manual: true));
  }

  /// Ob [password] das aktuelle Hauptpasswort ist.
  Future<bool> isPassword(String password) async {
    final vault = await ref.read(vaultRepositoryProvider.future);
    final crypto = await ref.read(vaultCryptoProvider.future);
    final sample = crypto.seal(Uint8List(0), vault.syncKeys.first);
    return await crypto.syncKeyFor(sample, password) == vault.syncKeys.first;
  }

  /// Öffnet die Datei an einem Ort, an dem ein anderes Hauptpasswort gilt. Es
  /// gilt danach auch hier. Gibt `false` zurück, wenn es nicht stimmt.
  Future<bool> unlock(String placeId, String password) async {
    final sealed = _locked[placeId];
    if (sealed == null) return false;
    final crypto = await ref.read(vaultCryptoProvider.future);
    final key = await crypto.syncKeyFor(sealed, password);
    try {
      crypto.open(sealed, key);
    } on VaultOpenException {
      return false;
    }
    await ref.read(vaultRepositoryProvider.notifier).useSyncKey(key);
    unawaited(sync(manual: true));
    return true;
  }

  /// Vertraut dem Server und versucht es gleich noch einmal.
  Future<void> trust(HostKey key) async {
    await ref.read(vaultRepositoryProvider.notifier).trustHostKey(key);
    await sync(manual: true);
  }

  Future<void> addPlace(String serverId) async {
    await ref.read(vaultRepositoryProvider.notifier).addSyncPlace(serverId);
    await sync(manual: true);
  }

  /// Gleicht dort nicht mehr ab. Die Datei bleibt liegen.
  Future<void> removePlace(String serverId) async {
    await ref.read(vaultRepositoryProvider.notifier).removeSyncPlace(serverId);
    _stored.remove(serverId);
    if (ref.mounted) state = {...state}..remove(serverId);
  }

  /// Fragt, wohin die Sicherungsdatei soll. Gibt `false` zurück, wenn der
  /// Mensch abgebrochen hat.
  Future<bool> saveBackup() async {
    final now = DateTime.now();
    final vault = await ref.read(vaultRepositoryProvider.future);
    final crypto = await ref.read(vaultCryptoProvider.future);
    final device = ref.read(deviceFilesProvider);
    final folder = await device.temporaryFolder();
    try {
      final day = now.toIso8601String().substring(0, 10);
      final file = File('${folder.path}/Bitsky-$day.bitsky');
      await file.writeAsBytes(
        crypto.seal(
          utf8.encode(vault.toDocument().encode()),
          vault.syncKeys.first,
        ),
      );
      if (!await device.saveAt(file.path)) return false;
    } finally {
      await folder.delete(recursive: true);
    }
    await ref.read(vaultRepositoryProvider.notifier).noteBackup(now);
    return true;
  }

  /// Ob die Datei überhaupt eine Sicherung dieser App ist.
  Future<bool> isBackup(Uint8List file) async {
    final crypto = await ref.read(vaultCryptoProvider.future);
    return crypto.isSealed(file);
  }

  /// Übernimmt eine Sicherungsdatei. Gibt `false` zurück, wenn das Passwort
  /// nicht stimmt oder die Datei beschädigt ist, das ist nicht zu
  /// unterscheiden. Wirft [SyncVersionException], wenn sie von einer neueren
  /// App stammt.
  Future<bool> restoreBackup(Uint8List sealed, String password) async {
    final crypto = await ref.read(vaultCryptoProvider.future);
    final key = await crypto.syncKeyFor(sealed, password);
    final SyncDocument document;
    try {
      document = SyncDocument.parse(utf8.decode(crypto.open(sealed, key)));
    } on VaultOpenException {
      return false;
    } on FormatException {
      return false;
    }
    await ref.read(vaultRepositoryProvider.notifier).restore(document, key);
    return true;
  }
}

/// Eine Liste, die nach ihrem Inhalt verglichen wird.
@immutable
class DeepList {
  const new(this.values);

  final List<Object?> values;

  @override
  bool operator ==(Object other) =>
      other is DeepList &&
      const ListEquality<Object?>().equals(values, other.values);

  @override
  int get hashCode => const ListEquality<Object?>().hash(values);
}
