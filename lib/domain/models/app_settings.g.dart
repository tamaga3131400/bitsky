// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => _AppSettings(
  themeMode:
      $enumDecodeNullable(_$AppThemeModeEnumMap, json['themeMode']) ??
      AppThemeMode.system,
  terminalAlwaysDark: json['terminalAlwaysDark'] as bool? ?? false,
  lock: $enumDecodeNullable(_$AppLockEnumMap, json['lock']) ?? AppLock.off,
  packs:
      (json['packs'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const ['copy'],
  splits:
      (json['splits'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ) ??
      const {},
);

Map<String, dynamic> _$AppSettingsToJson(_AppSettings instance) =>
    <String, dynamic>{
      'themeMode': _$AppThemeModeEnumMap[instance.themeMode]!,
      'terminalAlwaysDark': instance.terminalAlwaysDark,
      'lock': _$AppLockEnumMap[instance.lock]!,
      'packs': instance.packs,
      'splits': instance.splits,
    };

const _$AppThemeModeEnumMap = {
  AppThemeMode.system: 'system',
  AppThemeMode.light: 'light',
  AppThemeMode.dark: 'dark',
};

const _$AppLockEnumMap = {
  AppLock.off: 'off',
  AppLock.immediately: 'immediately',
  AppLock.minute: 'minute',
  AppLock.fiveMinutes: 'fiveMinutes',
  AppLock.start: 'start',
};
