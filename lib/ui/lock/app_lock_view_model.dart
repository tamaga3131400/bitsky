import 'package:bitsky/data/services/device_lock.dart';
import 'package:bitsky/domain/models/app_settings.dart';
import 'package:bitsky/ui/settings/settings_view_model.dart';
import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_lock_view_model.g.dart';

/// Ob gerade die Sperrseite zu sehen ist.
@Riverpod(keepAlive: true)
bool isLocked(Ref ref) =>
    ref.watch(settingsViewModelProvider.select((s) => s.lock)) != AppLock.off &&
    !ref.watch(appLockViewModelProvider);

/// Der Zustand sagt, ob der Mensch sich seit dem letzten Sperren ausgewiesen
/// hat. Verbindungen laufen unabhängig davon weiter.
@Riverpod(keepAlive: true)
class AppLockViewModel extends _$AppLockViewModel {
  DateTime? _hiddenAt;
  bool _asking = false;

  /// Von selbst fragt die App nach jedem Sperren nur einmal. Sonst käme nach
  /// dem Abbrechen sofort die nächste Frage.
  bool _asksItself = true;

  @override
  bool build() => false;

  AppLock get _lock => ref.read(settingsViewModelProvider).lock;

  void onHide() {
    _hiddenAt = clock.now();
    // Der Gerätecode ist bei Android eine eigene Seite, das zählt nicht.
    if (!_asking) _asksItself = true;
  }

  void onShow() {
    final since = _hiddenAt;
    _hiddenAt = null;
    final limit = switch (_lock) {
      AppLock.off || AppLock.start => null,
      AppLock.immediately => Duration.zero,
      AppLock.minute => const Duration(minutes: 1),
      AppLock.fiveMinutes => const Duration(minutes: 5),
    };
    if (since == null || limit == null) return;
    final away = clock.now().difference(since);
    // Negativ, wenn jemand die Uhr zurückgestellt hat.
    if (away >= limit || away.isNegative) state = false;
  }

  /// Fragt nach Gesicht, Fingerabdruck oder Gerätecode. Mit [byItself] nur,
  /// wenn das seit dem letzten Sperren noch nicht geschehen ist.
  Future<void> unlock(String reason, {bool byItself = false}) async {
    if (byItself && !_asksItself) return;
    // Hat das Gerät keine Sperre mehr, soll die App niemanden aussperren.
    await _check(reason);
  }

  /// Schaltet die Sperre um. Dafür muss man sich ausweisen, damit niemand sie
  /// an einem offen liegenden Gerät abschaltet.
  Future<DeviceCheck> change(AppLock lock, String reason) async {
    if ((lock == AppLock.off) != (_lock == AppLock.off)) {
      final result = await _check(reason);
      final refused =
          result == DeviceCheck.failed ||
          result == DeviceCheck.unavailable && lock != AppLock.off;
      if (refused) return result;
    }
    await ref.read(settingsViewModelProvider.notifier).setLock(lock);
    return DeviceCheck.passed;
  }

  Future<DeviceCheck> _check(String reason) async {
    if (_asking) return DeviceCheck.failed;
    _asking = true;
    _asksItself = false;
    try {
      final result = await ref.read(deviceLockProvider).check(reason);
      if (result != DeviceCheck.failed) {
        state = true;
        _hiddenAt = null;
      }
      return result;
    } finally {
      _asking = false;
    }
  }
}
