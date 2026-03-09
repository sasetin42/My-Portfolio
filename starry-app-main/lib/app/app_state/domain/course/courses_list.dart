import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/course/teacher_card.dart';

part 'courses_list.freezed.dart';
// part 'courses_list.g.dart';

@freezed
abstract class CoursesList with _$CoursesList {
  const factory CoursesList({
    required int courseId,
    required String title,
    required String category,
    required String description,
    required TeacherCard teacher,
    required String headerUrl,
    required int capacity,
    required int enrolledCount,
    required String status,
    required double price,
    required String currency,
    required List<String> schedules,
  }) = _CoursesList;
}


