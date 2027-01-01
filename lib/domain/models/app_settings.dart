import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

enum AppThemeMode { system, light, dark }

/// Wann die App nach Gesicht, Fingerabdruck oder Gerätecode fragt.
enum AppLock { off, immediately, minute, fiveMinutes, start }

@freezed
abstract class AppSettings with _$AppSettings {
  const factory({
    @Default(AppThemeMode.system) AppThemeMode themeMode,
    @Default(false) bool terminalAlwaysDark,
    @Default(AppLock.off) AppLock lock,

    /// Eingeschaltete Befehlspakete, das Paket „System“ gilt immer.
    @Default(['copy']) List<String> packs,

    /// Verschobene Grenzen zwischen Bereichen: Anteil der linken Seite.
    @Default({}) Map<String, double> splits,
  }) = _AppSettings;

  factory fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);
}
