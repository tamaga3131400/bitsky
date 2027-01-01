// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Server _$ServerFromJson(Map<String, dynamic> json) => _Server(
  id: json['id'] as String,
  name: json['name'] as String,
  host: json['host'] as String,
  user: json['user'] as String,
  port: (json['port'] as num?)?.toInt() ?? 22,
  group: json['group'] as String? ?? '',
  icon:
      $enumDecodeNullable(_$ServerIconEnumMap, json['icon']) ??
      ServerIcon.server,
  tmux: json['tmux'] as bool? ?? false,
  jumpId: json['jumpId'] as String?,
  ports:
      (json['ports'] as List<dynamic>?)
          ?.map((e) => PortRule.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ServerToJson(_Server instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'host': instance.host,
  'user': instance.user,
  'port': instance.port,
  'group': instance.group,
  'icon': _$ServerIconEnumMap[instance.icon]!,
  'tmux': instance.tmux,
  'jumpId': instance.jumpId,
  'ports': instance.ports,
};

const _$ServerIconEnumMap = {
  ServerIcon.web: 'web',
  ServerIcon.mail: 'mail',
  ServerIcon.database: 'database',
  ServerIcon.backup: 'backup',
  ServerIcon.media: 'media',
  ServerIcon.code: 'code',
  ServerIcon.cloud: 'cloud',
  ServerIcon.server: 'server',
};
