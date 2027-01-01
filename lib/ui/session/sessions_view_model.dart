import 'dart:async';

import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/data/services/ssh_service.dart';
import 'package:bitsky/domain/models/credential.dart';
import 'package:bitsky/domain/models/host_key.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/vault_data.dart';
import 'package:bitsky/ui/session/terminal_pane.dart';
import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sessions_view_model.freezed.dart';
part 'sessions_view_model.g.dart';

@freezed
sealed class TabStatus with _$TabStatus {
  /// Noch nicht verbunden: Die Übersicht zeigt, womit es gleich losgeht.
  const factory ready() = TabReady;
  const factory connecting() = TabConnecting;

  /// Der Server ist unbekannt, der Mensch muss entscheiden.
  const factory askHostKey(HostKey key) = TabAskHostKey;
  const factory hostKeyChanged(HostKey key) = TabHostKeyChanged;

  /// Gefragt ist die Anmeldung bei [server], das kann ein Sprungserver sein.
  /// [retry] heißt: Er hat das letzte Passwort abgelehnt.
  const factory askPassword({required Server server, required bool retry}) =
      TabAskPassword;
  const factory askPassphrase({
    required Server server,
    required String keyName,
    required bool retry,
  }) = TabAskPassphrase;
  const factory connected() = TabConnected;

  /// Die Verbindung ist abgerissen, die App versucht es von selbst wieder.
  const factory reconnecting() = TabReconnecting;
  const factory closed() = TabClosed;
  const factory failed(
    SshFailure failure, {
    required Server server,
    @Default('') String detail,
  }) = TabFailed;
}

/// Was der farbige Punkt zeigt, das Wichtigste zuerst.
enum TabActivity { connected, busy, offline }

/// Was ein verbundener Tab zeigt.
enum SessionPane { terminal, files, ports }

@freezed
abstract class SessionTab with _$SessionTab {
  const factory({
    required int id,
    required Server server,
    @Default(TabStatus.connecting()) TabStatus status,
    @Default(SessionPane.terminal) SessionPane pane,

    /// Seit wann [status] gilt.
    DateTime? since,
  }) = _SessionTab;

  const new _();

  /// `null`, solange der Tab nur die Übersicht zeigt.
  TabActivity? get activity => switch (status) {
    TabReady() => null,
    TabConnected() => .connected,
    TabClosed() || TabFailed() || TabHostKeyChanged() => .offline,
    TabConnecting() ||
    TabReconnecting() ||
    TabAskHostKey() ||
    TabAskPassword() ||
    TabAskPassphrase() => .busy,
  };
}

@freezed
abstract class SessionsState with _$SessionsState {
  const factory({@Default([]) List<SessionTab> tabs, int? activeId}) =
      _SessionsState;

  const new _();

  SessionTab? get active => tabs.where((t) => t.id == activeId).firstOrNull;

  /// Tabs des Servers, ohne solche, die nur die Übersicht zeigen.
  List<SessionTab> openFor(String serverId) => [
    for (final tab in tabs)
      if (tab.server.id == serverId && tab.activity != null) tab,
  ];
}

/// Alles, was zu einem Tab gehört und nicht angezeigt wird.
class _Runtime {
  new(this.slot);

  /// Nummer des Tabs bei diesem Server. Bestimmt die Sitzung in `tmux`.
  final int slot;
  final emulator = TerminalEmulator();
  SshConnection? connection;
  // Wird in disconnect() beendet.
  // ignore: cancel_subscriptions
  StreamSubscription<String>? output;

  /// Für diesen Tab eingegeben, je Server auf dem Weg. Hat Vorrang vor dem
  /// Gespeicherten.
  final entered = <String, Credential>{};

  /// Speichert [entered], sobald die Anmeldung damit geklappt hat.
  final remember = <String, Future<void> Function()>{};

  void forget(String serverId) {
    entered.remove(serverId);
    remember.remove(serverId);
  }

  /// Zählt Verbindungsversuche, damit veraltete Antworten nichts ändern.
  int attempt = 0;

  /// Automatische Versuche seit der letzten stabilen Verbindung.
  int retries = 0;
  Timer? timer;

  Future<void> disconnect() async {
    attempt++;
    timer?.cancel();
    emulator
      ..onInput = null
      ..onResize = null;
    final oldConnection = connection;
    final oldOutput = output;
    connection = null;
    output = null;
    // Nicht warten: Ohne Netz kann das Schließen beliebig lange dauern.
    unawaited(oldConnection?.close());
    await oldOutput?.cancel();
  }
}

@Riverpod(keepAlive: true)
class SessionsViewModel extends _$SessionsViewModel {
  /// Wartezeiten vor den automatischen Versuchen, zusammen gut drei Minuten.
  static const List<Duration> retryDelays = [
    Duration.zero,
    Duration(seconds: 2),
    Duration(seconds: 5),
    Duration(seconds: 10),
    Duration(seconds: 20),
    Duration(seconds: 30),
    Duration(seconds: 30),
    Duration(seconds: 30),
    Duration(seconds: 30),
    Duration(seconds: 30),
  ];

  /// Hält eine Verbindung so lange, zählen frühere Versuche nicht mehr.
  static const stableAfter = Duration(seconds: 30);

  final _runtimes = <int, _Runtime>{};
  int _nextId = 1;

  @override
  SessionsState build() {
    ref.onDispose(() {
      for (final runtime in _runtimes.values) {
        unawaited(runtime.disconnect());
        runtime.emulator.dispose();
      }
    });
    ref.listen(vaultRepositoryProvider, (before, after) {
      if ((before?.value, after.value) case (final old?, final now?)) {
        _onVaultChanged(old, now);
      }
    });
    return const SessionsState();
  }

  TerminalEmulator emulatorOf(int tabId) => _runtimes[tabId]!.emulator;

  /// Die stehende Verbindung des Tabs.
  SshConnection? connectionOf(int tabId) => _runtimes[tabId]?.connection;

  /// Zeigt den vorhandenen Tab des Servers, sonst seine Übersicht. Verbunden
  /// wird erst mit [reconnect].
  void openOrShow(Server server) {
    final existing = state.tabs
        .where((t) => t.server.id == server.id)
        .lastOrNull;
    if (existing == null) {
      openNew(server, connect: false);
    } else {
      select(existing.id);
    }
  }

  /// Öffnet einen weiteren Tab. Ohne [connect] zeigt er nur die Übersicht.
  void openNew(Server server, {bool connect = true}) {
    // Eine ungenutzte Übersicht macht Platz, sonst sammeln sie sich an.
    final unused = state.tabs.where((t) => t.status is TabReady).firstOrNull;
    final used = {
      for (final tab in state.tabs)
        if (tab.server.id == server.id) _runtimes[tab.id]!.slot,
    };
    var slot = 1;
    while (used.contains(slot)) {
      slot++;
    }
    final tab = SessionTab(
      id: _nextId++,
      server: server,
      status: connect ? const .connecting() : const .ready(),
    );
    _runtimes[tab.id] = _Runtime(slot);
    state = state.copyWith(tabs: [...state.tabs, tab], activeId: tab.id);
    if (unused != null) unawaited(close(unused.id));
    if (connect) unawaited(_connect(tab.id));
  }

  void select(int tabId) => state = state.copyWith(activeId: tabId);

  void show(int tabId, SessionPane pane) =>
      _update(tabId, (tab) => tab.copyWith(pane: pane));

  Future<void> close(int tabId) async {
    final index = state.tabs.indexWhere((t) => t.id == tabId);
    if (index < 0) return;
    final tabs = [...state.tabs]..removeAt(index);
    final neighbour = tabs.isEmpty
        ? null
        : tabs[index.clamp(0, tabs.length - 1)].id;
    state = SessionsState(
      tabs: tabs,
      activeId: state.activeId == tabId ? neighbour : state.activeId,
    );
    final runtime = _runtimes.remove(tabId);
    await runtime?.disconnect();
    runtime?.emulator.dispose();
  }

  /// Verbindet einen Tab, der gerade nicht verbunden ist.
  Future<void> reconnect(int tabId) async {
    final runtime = _runtimes[tabId];
    if (runtime == null) return;
    runtime.retries = 0;
    _setStatus(tabId, const TabStatus.connecting());
    await runtime.disconnect();
    runtime.emulator.prepareReconnect();
    await _connect(tabId);
  }

  /// Bricht das Verbinden ab und zeigt wieder die Übersicht.
  Future<void> cancelConnecting(int tabId) async {
    if (_tab(tabId)?.status is! TabConnecting) return;
    _setStatus(tabId, const TabStatus.ready());
    await _runtimes[tabId]?.disconnect();
  }

  /// Bricht die automatischen Versuche ab.
  Future<void> stopReconnecting(int tabId) async {
    if (_tab(tabId)?.status is! TabReconnecting) return;
    _setStatus(tabId, const TabStatus.closed());
    await _runtimes[tabId]?.disconnect();
  }

  Future<void> answerHostKey(int tabId, {required bool trust}) async {
    final status = _tab(tabId)?.status;
    if (status is! TabAskHostKey) return;
    if (!trust) {
      _setStatus(tabId, const TabStatus.ready());
      return;
    }
    _setStatus(tabId, const TabStatus.connecting());
    await ref.read(vaultRepositoryProvider.notifier).trustHostKey(status.key);
    await _connect(tabId);
  }

  /// Antwort auf [TabAskPassword] und [TabAskPassphrase].
  Future<void> answerSecret(
    int tabId,
    String secret, {
    required bool remember,
  }) async {
    final tab = _tab(tabId);
    final runtime = _runtimes[tabId];
    if (tab == null || runtime == null) return;
    final vault = ref.read(vaultRepositoryProvider.notifier);
    switch (tab.status) {
      case TabAskPassword(:final server):
        runtime
          ..forget(server.id)
          ..entered[server.id] = Credential.password(secret);
        if (remember) {
          runtime.remember[server.id] = () =>
              vault.setLogin(server.id, .password(secret));
        }
      case TabAskPassphrase(:final server):
        final data = await ref.read(vaultRepositoryProvider.future);
        final key = data.keyOf(server.id);
        if (key == null) return;
        runtime
          ..forget(server.id)
          ..entered[server.id] = Credential.key(key.pem, passphrase: secret);
        if (remember) {
          runtime.remember[server.id] = () =>
              vault.saveKey(key.copyWith(passphrase: secret));
        }
      default:
        return;
    }
    _setStatus(tabId, const TabStatus.connecting());
    await _connect(tabId);
  }

  /// Nach der Rückkehr in die App: Das System hat Verbindungen im Hintergrund
  /// vielleicht getrennt, ohne dass die App es gemerkt hat.
  void onResume() {
    for (final tab in state.tabs) {
      final runtime = _runtimes[tab.id];
      switch (tab.status) {
        case TabConnected():
          unawaited(
            runtime?.connection?.checkAlive(const Duration(seconds: 4)),
          );
        case TabReconnecting() when runtime?.timer?.isActive ?? false:
          runtime?.timer?.cancel();
          unawaited(_connect(tab.id));
        default:
      }
    }
  }

  /// Wartet ein Tab auf eine Antwort oder zeigt einen Fehler, ist beides nach
  /// einer Änderung am Server überholt. Dann zeigt er wieder die Übersicht mit
  /// den neuen Angaben, verbunden wird erst auf Knopfdruck. Stehende
  /// Verbindungen bleiben, wie sie sind.
  void _onVaultChanged(VaultData old, VaultData now) {
    for (final tab in state.tabs) {
      final server = now.serverById(tab.server.id);
      final runtime = _runtimes[tab.id];
      if (runtime == null) continue;
      if (tab.status is TabReady) {
        if (server == null) {
          unawaited(close(tab.id));
        } else {
          _update(tab.id, (tab) => tab.copyWith(server: server));
        }
      }
      if (server == null) continue;

      final route = now.routeTo(server);
      final newLogins = [
        for (final hop in route)
          if (old.credentialFor(hop.id) != now.credentialFor(hop.id)) hop.id,
      ];
      final newRoute = !const ListEquality<String>().equals(
        [for (final hop in route) hop.address],
        [
          for (final hop in old.routeTo(old.serverById(server.id) ?? server))
            hop.address,
        ],
      );
      final hostKeyForgotten = route.any(
        (hop) =>
            old.hostKeysOf(hop.host, hop.port).isNotEmpty &&
            now.hostKeysOf(hop.host, hop.port).isEmpty,
      );
      if (newLogins.isEmpty && !newRoute && !hostKeyForgotten) continue;

      // Sonst ginge ein früher eingetipptes Passwort dem neuen Schlüssel vor.
      newLogins.forEach(runtime.forget);
      switch (tab.status) {
        case TabAskPassword() ||
            TabAskPassphrase() ||
            TabAskHostKey() ||
            TabHostKeyChanged() ||
            TabFailed():
          _update(tab.id, (tab) => tab.copyWith(server: server));
          _setStatus(tab.id, const TabStatus.ready());
        case TabReady() ||
            TabConnecting() ||
            TabConnected() ||
            TabReconnecting() ||
            TabClosed():
      }
    }
  }

  /// Endet, sobald die Verbindung steht oder feststeht, warum nicht.
  Future<void> _connect(int tabId) async {
    final runtime = _runtimes[tabId];
    if (runtime == null) return;
    final attempt = ++runtime.attempt;
    bool isStale() => runtime.attempt != attempt;

    final VaultData vault;
    try {
      vault = await ref.read(vaultRepositoryProvider.future);
    } on Object catch (e) {
      if (isStale()) return;
      _setStatus(
        tabId,
        TabStatus.failed(
          SshFailure.other,
          server: _tab(tabId)!.server,
          detail: '$e',
        ),
      );
      return;
    }
    if (isStale()) return;
    // Der Server kann seit dem Öffnen des Tabs bearbeitet worden sein.
    final server =
        vault.serverById(_tab(tabId)!.server.id) ?? _tab(tabId)!.server;
    _update(tabId, (tab) => tab.copyWith(server: server));

    final route = <SshHop>[];
    for (final hop in vault.routeTo(server)) {
      final credential = runtime.entered[hop.id] ?? vault.credentialFor(hop.id);
      if (credential == null) {
        _setStatus(tabId, TabStatus.askPassword(server: hop, retry: false));
        return;
      }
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

    // Bei einem unbekannten Server endet dieser Versuch, und erst nach der
    // Antwort beginnt ein neuer. Sonst trennt der Server beim Überlegen.
    TabStatus? question;
    final emulator = runtime.emulator;
    try {
      final connection = await ref
          .read(sshServiceProvider)
          .connect(
            route,
            columns: emulator.columns,
            rows: emulator.rows,
            tmuxSession: server.tmux ? 'bitsky-${runtime.slot}' : null,
            verifyHostKey: (key) {
              switch (vault.check(key)) {
                case HostKeyStatus.known:
                  return true;
                case HostKeyStatus.changed:
                  question = TabStatus.hostKeyChanged(key);
                case HostKeyStatus.unknown:
                  question = TabStatus.askHostKey(key);
              }
              return false;
            },
          );
      if (isStale()) {
        await connection.close();
        return;
      }
      runtime
        ..connection = connection
        ..output = connection.output.listen(emulator.write);
      emulator
        ..onInput = connection.write
        ..onResize = connection.resize;
      // Die Größe kann sich während der Anmeldung geändert haben.
      connection.resize(emulator.columns, emulator.rows);
      _setStatus(tabId, const TabStatus.connected());
      runtime.timer = Timer(stableAfter, () => runtime.retries = 0);
      for (final save in runtime.remember.values) {
        unawaited(save());
      }
      runtime.remember.clear();

      unawaited(
        connection.done.then((end) {
          if (!isStale()) _handleEnd(tabId, runtime, end);
        }),
      );
    } on SshException catch (e) {
      if (isStale()) return;
      final failedAt = e.server ?? server;
      final wasPassword = route.any(
        (hop) =>
            hop.server.id == failedAt.id &&
            hop.credential is PasswordCredential,
      );
      switch (e.failure) {
        case SshFailure.hostKeyRejected:
          _setStatus(tabId, question ?? const TabStatus.closed());
        case SshFailure.authFailed when wasPassword:
          runtime.forget(failedAt.id);
          _setStatus(
            tabId,
            TabStatus.askPassword(server: failedAt, retry: true),
          );
        case SshFailure.passphraseNeeded || SshFailure.wrongPassphrase:
          runtime.forget(failedAt.id);
          _setStatus(
            tabId,
            TabStatus.askPassphrase(
              server: failedAt,
              keyName: vault.keyOf(failedAt.id)?.name ?? '',
              retry: e.failure == SshFailure.wrongPassphrase,
            ),
          );
        case SshFailure.unreachable || SshFailure.interrupted
            when _tab(tabId)?.status is TabReconnecting:
          _scheduleRetry(tabId, runtime);
        case SshFailure.unreachable ||
            SshFailure.interrupted ||
            SshFailure.forwardingDenied ||
            SshFailure.authFailed ||
            SshFailure.badKey ||
            SshFailure.other:
          _setStatus(
            tabId,
            TabStatus.failed(e.failure, server: failedAt, detail: e.detail),
          );
      }
    } on Object catch (e) {
      // Womit niemand gerechnet hat: Auch dann nicht stumm „Verbinde“ zeigen.
      if (isStale()) return;
      _setStatus(
        tabId,
        TabStatus.failed(
          SshFailure.other,
          server: _tab(tabId)!.server,
          detail: '$e',
        ),
      );
    }
  }

  void _handleEnd(int tabId, _Runtime runtime, ShellEnd end) {
    unawaited(runtime.disconnect());
    switch (end) {
      case ShellEnd.exited:
        _setStatus(tabId, const TabStatus.closed());
      case ShellEnd.lost:
        runtime.emulator.prepareReconnect();
        _scheduleRetry(tabId, runtime);
    }
  }

  void _scheduleRetry(int tabId, _Runtime runtime) {
    if (runtime.retries >= retryDelays.length) {
      _setStatus(tabId, const TabStatus.closed());
      return;
    }
    _setStatus(tabId, const TabStatus.reconnecting());
    runtime.timer = Timer(
      retryDelays[runtime.retries++],
      () => _connect(tabId),
    );
  }

  SessionTab? _tab(int tabId) =>
      state.tabs.where((t) => t.id == tabId).firstOrNull;

  void _setStatus(int tabId, TabStatus status) => _update(
    tabId,
    (tab) => tab.copyWith(status: status, since: DateTime.now()),
  );

  void _update(int tabId, SessionTab Function(SessionTab tab) change) =>
      state = state.copyWith(
        tabs: [
          for (final tab in state.tabs)
            if (tab.id == tabId) change(tab) else tab,
        ],
      );
}
