import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/features/authentication/data/models/course/teacher_card_api_model.dart';

part 'courses_list_api_model.freezed.dart';
part 'courses_list_api_model.g.dart';

@freezed
abstract class CoursesListApiModel with _$CoursesListApiModel {
  const factory CoursesListApiModel({
    @JsonKey(name: 'course_id') required int courseId,
    required String title,
    required String category,
    required String description,
    required TeacherCardApiModel teacher,
    @JsonKey(name: 'header_url') required String headerUrl,
    required int capacity,
    @JsonKey(name: 'enrolled_count') required int enrolledCount,
    required String status,
    required double price,
    required String currency,
    required List<String> schedules,
  }) = _CoursesListApiModel;

  factory CoursesListApiModel.fromJson(Map<String, dynamic> json) =>
      _$CoursesListApiModelFromJson(json);
}
