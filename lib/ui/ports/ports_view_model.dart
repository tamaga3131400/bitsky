import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/data/services/ssh_service.dart';
import 'package:bitsky/domain/models/port_rule.dart';
import 'package:bitsky/ui/session/sessions_view_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'ports_view_model.freezed.dart';
part 'ports_view_model.g.dart';

@freezed
sealed class PortStatus with _$PortStatus {
  /// Ausgeschaltet, oder der Server ist nicht verbunden.
  const factory idle() = PortIdle;

  /// Der Port ist offen. [lastFailure] ist die letzte Verbindung, die
  /// dahinter gescheitert ist.
  const factory open({PortFailure? lastFailure}) = PortOpen;
  const factory failed(PortFailure failure) = PortFailed;
}

/// Eine Regel und die Verbindung, über die sie gerade läuft.
class _Running {
  new(this.rule, this.connection);

  final PortRule rule;
  final SshConnection connection;

  /// `null`, wenn sich der Port nicht öffnen ließ.
  PortTunnel? tunnel;
}

/// Hält die eingeschalteten Ports aller verbundenen Server offen. Mehrere Tabs
/// eines Servers teilen sich einen Port, denn er lässt sich nur einmal öffnen.
///
/// Der Zustand nennt den Status je Regel-ID.
@Riverpod(keepAlive: true)
class PortsViewModel extends _$PortsViewModel {
  final _running = <String, _Running>{};
  Future<void> _queue = Future.value();

  @override
  Map<String, PortStatus> build() {
    ref
      ..listen(sessionsViewModelProvider, (_, _) => _sync())
      ..listen(vaultRepositoryProvider, (_, _) => _sync());
    return const {};
  }

  Future<void> save(String serverId, PortRule rule) =>
      ref.read(vaultRepositoryProvider.notifier).savePort(serverId, rule);

  Future<void> delete(String serverId, String ruleId) =>
      ref.read(vaultRepositoryProvider.notifier).deletePort(serverId, ruleId);

  /// Nacheinander, damit ein Port wieder frei ist, bevor er neu öffnet.
  void _sync() => _queue = _queue.then((_) => _apply());

  Future<void> _apply() async {
    final wanted = _wanted();
    for (final MapEntry(:key, :value) in _running.entries.toList()) {
      final next = wanted[key];
      if (next?.rule == value.rule &&
          identical(next?.connection, value.connection)) {
        continue;
      }
      await value.tunnel?.close();
      _running.remove(key);
      _setStatus(key, null);
    }
    for (final MapEntry(:key, :value) in wanted.entries) {
      if (_running.containsKey(key)) continue;
      _running[key] = value;
      try {
        value.tunnel = await value.connection.openTunnel(
          value.rule,
          onFailure: (failure) {
            if (identical(_running[key], value)) {
              _setStatus(key, PortStatus.open(lastFailure: failure));
            }
          },
        );
        _setStatus(key, const PortStatus.open());
      } on PortException catch (e) {
        _setStatus(key, PortStatus.failed(e.failure));
      }
    }
  }

  /// Was laufen soll: jede eingeschaltete Regel über den ersten verbundenen
  /// Tab ihres Servers.
  Map<String, _Running> _wanted() {
    final vault = ref.read(vaultRepositoryProvider).value;
    final sessions = ref.read(sessionsViewModelProvider.notifier);
    final wanted = <String, _Running>{};
    for (final tab in ref.read(sessionsViewModelProvider).tabs) {
      final connection = sessions.connectionOf(tab.id);
      if (tab.status is! TabConnected || connection == null) continue;
      final server = vault?.serverById(tab.server.id);
      for (final rule in server?.ports ?? const <PortRule>[]) {
        if (rule.enabled) {
          wanted.putIfAbsent(rule.id, () => _Running(rule, connection));
        }
      }
    }
    return wanted;
  }

  void _setStatus(String ruleId, PortStatus? status) =>
      state = {...state, ruleId: ?status}
        ..removeWhere((id, _) => id == ruleId && status == null);
}

@freezed
abstract class PortEntry with _$PortEntry {
  const factory(PortRule rule, PortStatus status) = _PortEntry;
}

/// Die Ports eines Servers mit ihrem Status.
@riverpod
List<PortEntry> portEntries(Ref ref, String serverId) {
  final vault = ref.watch(vaultRepositoryProvider).value;
  final rules = vault?.serverById(serverId)?.ports ?? const <PortRule>[];
  final status = ref.watch(portsViewModelProvider);
  return [
    for (final rule in rules)
      PortEntry(rule, status[rule.id] ?? const PortStatus.idle()),
  ];
}
