// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeacherApiModel _$TeacherApiModelFromJson(Map<String, dynamic> json) =>
    _TeacherApiModel(
      teacherId: (json['id'] as num).toInt(),
      teacherFullName: json['full_name'] as String,
      avatarUrl: json['avatar_url'] as String,
      bio: json['bio'] as String?,
      countCourse: (json['courses_count'] as num?)?.toInt(),
      ratings: (json['rating'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$TeacherApiModelToJson(_TeacherApiModel instance) =>
    <String, dynamic>{
      'id': instance.teacherId,
      'full_name': instance.teacherFullName,
      'avatar_url': instance.avatarUrl,
      'bio': instance.bio,
      'courses_count': instance.countCourse,
      'rating': instance.ratings,
    };
