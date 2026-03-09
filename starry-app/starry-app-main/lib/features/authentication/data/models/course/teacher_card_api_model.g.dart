// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_card_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeacherCardApiModel _$TeacherCardApiModelFromJson(Map<String, dynamic> json) =>
    _TeacherCardApiModel(
      id: (json['id'] as num).toInt(),
      fullName: json['full_name'] as String,
      avatarUrl: json['avatar_url'] as String,
    );

Map<String, dynamic> _$TeacherCardApiModelToJson(
  _TeacherCardApiModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'full_name': instance.fullName,
  'avatar_url': instance.avatarUrl,
};
