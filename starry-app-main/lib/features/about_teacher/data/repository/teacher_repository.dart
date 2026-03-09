import 'package:starry_app/app/app_state/domain/entities/teacher/teacher.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';

abstract class TeacherRepository {
  Future<Result<List<Teacher>, OperationsError>> getAllTeacher();
}