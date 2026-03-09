import 'package:starry_app/app/app_state/domain/entities/course/course.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/course/data/models/course_api_model.dart';
import 'package:starry_app/features/course/data/repositories/course_repository.dart';
import 'package:starry_app/features/course/data/services/course_api_client.dart';

class CourseRepositoryDev extends CourseRepository {
  final CourseApiClient _courseApiClient;

  CourseRepositoryDev({required CourseApiClient courseApiClient})
    : _courseApiClient = courseApiClient;

  @override
  Future<Result<List<Course>, OperationsError>> getAllCourses() async {
    final result = await _courseApiClient.getAllCourses();

    switch (result) {
      case Ok():
        final courses = result.value;
        return Result.ok(courses.map((e) => e.toDomain()).toList());
      case Error():
        appLogger.w(result.error.message);
        return Result.error(result.error);
    }
  }
}
