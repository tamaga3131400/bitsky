// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'port_rule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PortRule _$PortRuleFromJson(Map<String, dynamic> json) => _PortRule(
  id: json['id'] as String,
  localPort: (json['localPort'] as num).toInt(),
  port: (json['port'] as num).toInt(),
  host: json['host'] as String? ?? 'localhost',
  name: json['name'] as String? ?? '',
  enabled: json['enabled'] as bool? ?? true,
);

Map<String, dynamic> _$PortRuleToJson(_PortRule instance) => <String, dynamic>{
  'id': instance.id,
  'localPort': instance.localPort,
  'port': instance.port,
  'host': instance.host,
  'name': instance.name,
  'enabled': instance.enabled,
};
