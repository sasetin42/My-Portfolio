// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Course _$CourseFromJson(Map<String, dynamic> json) => _Course(
  courseId: (json['courseId'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String,
  headerUrl: json['headerUrl'] as String,
  teacher: Teacher.fromJson(json['teacher'] as Map<String, dynamic>),
  capacity: (json['capacity'] as num).toInt(),
  level: $enumDecode(_$CourseLevelEnumMap, json['level']),
  price: (json['price'] as num).toDouble(),
  schedule: (json['schedule'] as List<dynamic>)
      .map((e) => e == null ? null : DateTime.parse(e as String))
      .toList(),
);

Map<String, dynamic> _$CourseToJson(_Course instance) => <String, dynamic>{
  'courseId': instance.courseId,
  'title': instance.title,
  'description': instance.description,
  'headerUrl': instance.headerUrl,
  'teacher': instance.teacher,
  'capacity': instance.capacity,
  'level': _$CourseLevelEnumMap[instance.level]!,
  'price': instance.price,
  'schedule': instance.schedule.map((e) => e?.toIso8601String()).toList(),
};

const _$CourseLevelEnumMap = {
  CourseLevel.beginner: 'beginner',
  CourseLevel.intermediate: 'intermediate',
  CourseLevel.advanced: 'advanced',
};
