import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/course/data/models/course_api_model.dart';
import 'package:starry_app/features/course/data/services/course_api_client.dart';

class CourseApiClientDev extends CourseApiClient {
  @override
  Future<Result<List<CourseApiModel>, OperationsError>> getAllCourses() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/json-response/get_courses.json',
      );
      final List<dynamic> jsonList = json.decode(jsonString);

      final result = jsonList.map((e) => CourseApiModel.fromJson(e),).toList();

      return Result.ok(result);

    } catch (e) {
      return Result.error(OperationsError(type: ErrorType.badRequest, message: e.toString()));
    }
  }
}
