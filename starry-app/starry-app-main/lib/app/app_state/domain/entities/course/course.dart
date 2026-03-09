
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/entities/teacher/teacher.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';

part 'course.freezed.dart';
part 'course.g.dart';

@freezed
abstract class Course with _$Course {

  const factory Course({
    required int courseId, 
    required String title, 
    required String description, 
    required String headerUrl,
    required Teacher teacher,
    required int capacity,
    required CourseLevel level, 
    required double price, 
    required List<DateTime?> schedule,
  }) = _Course;

  factory Course.fromJson(Map<String,dynamic> json) => _$CourseFromJson(json);
}
