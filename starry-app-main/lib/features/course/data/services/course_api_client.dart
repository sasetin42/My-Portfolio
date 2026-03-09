import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/course/data/models/course_api_model.dart';

abstract class CourseApiClient {
  Future<Result<List<CourseApiModel>, OperationsError>> getAllCourses();
}