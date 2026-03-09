import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/entities/teacher/teacher.dart';

part 'teacher_api_model.freezed.dart';
part 'teacher_api_model.g.dart';

@freezed
abstract class TeacherApiModel with _$TeacherApiModel {
  const factory TeacherApiModel({
    @JsonKey(name: "id") required int teacherId,
    @JsonKey(name: "full_name") required String teacherFullName,
    @JsonKey(name: "avatar_url") required String avatarUrl,
    String? bio,
    @JsonKey(name: "courses_count") int? countCourse,
    @JsonKey(name: "rating") double? ratings,
  }) = _TeacherApiModel;

  factory TeacherApiModel.fromJson(Map<String, dynamic> json) =>
      _$TeacherApiModelFromJson(json);
}

extension TeacherApiModelMapper on TeacherApiModel {
  Teacher toDomain() {
    return Teacher(
      id: teacherId,
      fullName: teacherFullName,
      avatarUrl: avatarUrl,
    );
  }
}
