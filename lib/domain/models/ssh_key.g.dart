// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ssh_key.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SshKey _$SshKeyFromJson(Map<String, dynamic> json) => _SshKey(
  id: json['id'] as String,
  name: json['name'] as String,
  pem: json['pem'] as String,
  passphrase: json['passphrase'] as String?,
);

Map<String, dynamic> _$SshKeyToJson(_SshKey instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'pem': instance.pem,
  'passphrase': instance.passphrase,
};
