import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/about_teacher/data/model/teacher_api_model.dart';
import 'package:starry_app/features/about_teacher/data/services/teacher_api_client.dart';

class TeacherApiClientDev extends TeacherApiClient {
  @override
  Future<Result<List<TeacherApiModel>, OperationsError>> getAllTeacher() async {
    try {
      final responseString = await rootBundle.loadString(
        "assets/json-response/get_teacher.json",
      );
      final List<dynamic> allTeacherObject = json.decode(responseString);

      final List<TeacherApiModel> allTeachers = allTeacherObject
          .map((item) => TeacherApiModel.fromJson(item))
          .toList();

      return Result.ok(allTeachers);
    } catch (e) {
      return Result.error(
        OperationsError(type: ErrorType.badRequest, message: e.toString()),
      );
    }
  }
}
