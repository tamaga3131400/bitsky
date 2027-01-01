import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/domain/models/app_settings.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_view_model.g.dart';

@Riverpod(keepAlive: true)
class SettingsViewModel extends _$SettingsViewModel {
  @override
  AppSettings build() =>
      ref.watch(
        vaultRepositoryProvider.select((data) => data.value?.settings),
      ) ??
      const AppSettings();

  Future<void> setThemeMode(AppThemeMode mode) =>
      _save(state.copyWith(themeMode: mode));

  Future<void> setTerminalAlwaysDark({required bool value}) =>
      _save(state.copyWith(terminalAlwaysDark: value));

  Future<void> setLock(AppLock lock) => _save(state.copyWith(lock: lock));

  Future<void> setPack(String id, {required bool enabled}) => _save(
    state.copyWith(
      packs: [...state.packs.where((pack) => pack != id), if (enabled) id],
    ),
  );

  /// Merkt sich eine verschobene Grenze, `null` stellt den Anfang wieder her.
  Future<void> setSplit(String name, double? share) => _save(
    state.copyWith(
      splits: {...state.splits, name: ?share}
        ..removeWhere((key, _) => key == name && share == null),
    ),
  );

  Future<void> _save(AppSettings settings) =>
      ref.read(vaultRepositoryProvider.notifier).saveSettings(settings);
}
