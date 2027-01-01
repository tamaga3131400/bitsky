// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'host_key.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HostKey _$HostKeyFromJson(Map<String, dynamic> json) => _HostKey(
  host: json['host'] as String,
  port: (json['port'] as num).toInt(),
  type: json['type'] as String,
  fingerprint: json['fingerprint'] as String,
);

Map<String, dynamic> _$HostKeyToJson(_HostKey instance) => <String, dynamic>{
  'host': instance.host,
  'port': instance.port,
  'type': instance.type,
  'fingerprint': instance.fingerprint,
};
