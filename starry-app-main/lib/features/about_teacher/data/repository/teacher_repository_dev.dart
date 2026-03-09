import 'package:starry_app/app/app_state/domain/entities/teacher/teacher.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/about_teacher/data/model/teacher_api_model.dart';
import 'package:starry_app/features/about_teacher/data/repository/teacher_repository.dart';
import 'package:starry_app/features/about_teacher/data/services/teacher_api_client.dart';

class TeacherRepositoryDev extends TeacherRepository {
  final TeacherApiClient _teacherApiClient;

  TeacherRepositoryDev({required TeacherApiClient teacherApiClient})
    : _teacherApiClient = teacherApiClient;

  @override
  Future<Result<List<Teacher>, OperationsError>> getAllTeacher() async {
    final result = await _teacherApiClient.getAllTeacher();

    switch (result) {
      case Ok():
        final List<TeacherApiModel> teachers = result.value;
        final teachersList = teachers.map((e) => e.toDomain()).toList();

        return Result.ok(teachersList);
      case Error():
        appLogger.w(result.error.message);
        return Result.error(result.error);
    }
  }
}
