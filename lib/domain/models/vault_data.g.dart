// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vault_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VaultData _$VaultDataFromJson(Map<String, dynamic> json) => _VaultData(
  version: (json['version'] as num?)?.toInt() ?? VaultData.currentVersion,
  servers:
      (json['servers'] as List<dynamic>?)
          ?.map((e) => Server.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  keys:
      (json['keys'] as List<dynamic>?)
          ?.map((e) => SshKey.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  logins:
      (json['logins'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, ServerLogin.fromJson(e as Map<String, dynamic>)),
      ) ??
      const {},
  hostKeys:
      (json['hostKeys'] as List<dynamic>?)
          ?.map((e) => HostKey.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  settings: json['settings'] == null
      ? const AppSettings()
      : AppSettings.fromJson(json['settings'] as Map<String, dynamic>),
  commands:
      (json['commands'] as List<dynamic>?)
          ?.map((e) => Command.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  syncPlaces:
      (json['syncPlaces'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  changes:
      (json['changes'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
  syncKeys:
      (json['syncKeys'] as List<dynamic>?)
          ?.map((e) => SyncKey.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  lastBackup: (json['lastBackup'] as num?)?.toInt(),
);

Map<String, dynamic> _$VaultDataToJson(_VaultData instance) =>
    <String, dynamic>{
      'version': instance.version,
      'servers': instance.servers,
      'keys': instance.keys,
      'logins': instance.logins,
      'hostKeys': instance.hostKeys,
      'settings': instance.settings,
      'commands': instance.commands,
      'syncPlaces': instance.syncPlaces,
      'changes': instance.changes,
      'syncKeys': instance.syncKeys,
      'lastBackup': instance.lastBackup,
    };
