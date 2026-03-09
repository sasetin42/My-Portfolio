import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/entities/course/course.dart';
import 'package:starry_app/app/app_state/domain/entities/teacher/teacher.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/features/about_teacher/data/model/teacher_api_model.dart';

part 'course_api_model.freezed.dart';
part 'course_api_model.g.dart';

@freezed
abstract class CourseApiModel with _$CourseApiModel {
  const factory CourseApiModel({
    @JsonKey(name: "course_id") required int courseId,
    required String title,
    required String description,
    required String level, // easy | medium | hard
    required TeacherApiModel teacher,
    @JsonKey(name: "header_url") required String headerUrl,
    required int capacity,
    @JsonKey(name: "enrolled_count") required int enrolledCount,
    required String status, // open | closed
    required double price,
    required String currency,
    required List<String> schedules, // ISO datetime strings
  }) = _CourseApiModel;

  factory CourseApiModel.fromJson(Map<String, dynamic> json) =>
      _$CourseApiModelFromJson(json);
}

extension CourseApiModelMapper on CourseApiModel {
  Course toDomain() {
    return Course(
      courseId: courseId,
      title: title,
      description: description,
      headerUrl: headerUrl,
      teacher: Teacher(
        id: teacher.teacherId,
        fullName: teacher.teacherFullName,
        avatarUrl: teacher.avatarUrl,
      ),
      capacity: capacity, 
      level: mapCourseLevel(level),
      price: price,
      schedule: schedules.map((e) => DateTime.parse(e)).toList(),
    );
  }
}

CourseLevel mapCourseLevel(String level) {
  switch (level) {
    case 'beginner':
      return CourseLevel.beginner;
    case 'intermediate':
      return CourseLevel.intermediate;

    case 'advanced':
      return CourseLevel.advanced;
    default:
      return CourseLevel.beginner;
  }
}

