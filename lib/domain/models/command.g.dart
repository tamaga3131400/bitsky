// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'command.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Command _$CommandFromJson(Map<String, dynamic> json) => _Command(
  id: json['id'] as String,
  title: json['title'] as String,
  text: json['text'] as String,
  hint: json['hint'] as String? ?? '',
  changes: json['changes'] as bool? ?? false,
  forMac: json['forMac'] as bool? ?? false,
);

Map<String, dynamic> _$CommandToJson(_Command instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'text': instance.text,
  'hint': instance.hint,
  'changes': instance.changes,
  'forMac': instance.forMac,
};
