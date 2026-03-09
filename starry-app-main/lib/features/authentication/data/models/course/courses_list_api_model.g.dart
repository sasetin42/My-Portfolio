// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'courses_list_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CoursesListApiModel _$CoursesListApiModelFromJson(Map<String, dynamic> json) =>
    _CoursesListApiModel(
      courseId: (json['course_id'] as num).toInt(),
      title: json['title'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      teacher: TeacherCardApiModel.fromJson(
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

Map<String, dynamic> _$CoursesListApiModelToJson(
  _CoursesListApiModel instance,
) => <String, dynamic>{
  'course_id': instance.courseId,
  'title': instance.title,
  'category': instance.category,
  'description': instance.description,
  'teacher': instance.teacher,
  'header_url': instance.headerUrl,
  'capacity': instance.capacity,
  'enrolled_count': instance.enrolledCount,
  'status': instance.status,
  'price': instance.price,
  'currency': instance.currency,
  'schedules': instance.schedules,
};
