// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CourseApiModel _$CourseApiModelFromJson(Map<String, dynamic> json) =>
    _CourseApiModel(
      courseId: (json['course_id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String,
      level: json['level'] as String,
      teacher: TeacherApiModel.fromJson(
        json['teacher'] as Map<String, dynamic>,
      ),
      headerUrl: json['header_url'] as String,
      capacity: (json['capacity'] as num).toInt(),
      enrolledCount: (json['enrolled_count'] as num).toInt(),
      status: json['status'] as String,
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String,
      schedules: (json['schedules'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$CourseApiModelToJson(_CourseApiModel instance) =>
    <String, dynamic>{
      'course_id': instance.courseId,
      'title': instance.title,
      'description': instance.description,
      'level': instance.level,
      'teacher': instance.teacher,
      'header_url': instance.headerUrl,
      'capacity': instance.capacity,
      'enrolled_count': instance.enrolledCount,
      'status': instance.status,
      'price': instance.price,
      'currency': instance.currency,
      'schedules': instance.schedules,
    };
