import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/about_teacher/data/model/teacher_api_model.dart';

abstract class TeacherApiClient {

  Future<Result<List<TeacherApiModel>, OperationsError>> getAllTeacher();
}