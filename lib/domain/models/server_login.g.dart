// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_login.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordLogin _$PasswordLoginFromJson(Map<String, dynamic> json) =>
    PasswordLogin(
      json['password'] as String,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$PasswordLoginToJson(PasswordLogin instance) =>
    <String, dynamic>{
      'password': instance.password,
      'runtimeType': instance.$type,
    };

KeyLogin _$KeyLoginFromJson(Map<String, dynamic> json) =>
    KeyLogin(json['keyId'] as String, $type: json['runtimeType'] as String?);

Map<String, dynamic> _$KeyLoginToJson(KeyLogin instance) => <String, dynamic>{
  'keyId': instance.keyId,
  'runtimeType': instance.$type,
};
