import 'package:starry_app/app/app_state/domain/entities/course/course.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';

abstract class CourseRepository {
  Future<Result<List<Course>, OperationsError>> getAllCourses();
}