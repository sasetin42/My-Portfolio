import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:http_parser/http_parser.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/features/authentication/data/services/authentication_api_client.dart';
import 'package:starry_app/features/authentication/data/models/login_api_model.dart';
import 'package:starry_app/features/authentication/domain/model/request/login_request.dart';
import 'package:starry_app/features/authentication/data/models/signup_api_model.dart';
import 'package:starry_app/features/authentication/data/models/verification_api_model.dart';
import 'package:starry_app/features/authentication/domain/model/request/user_profile_request.dart';
import 'package:starry_app/features/authentication/data/models/user_profile_api_model.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/errors/map_operations_error_dio.dart';
import 'package:starry_app/core/utils/result.dart';

class AuthenticationApiClientProduction implements AuthenticationApiClient {
  final Dio _dio;


  AuthenticationApiClientProduction(this._dio);

  Future<Result<T, OperationsError>> _safeRequest<T>(
    Future<Response> Function() request,
    T Function(dynamic json) fromJson,
  ) async {
    try {
      final response = await request();
      if (response.statusCode == 200) {
        final data = response.data ?? {};
        return Result.ok(fromJson(data));
      } else {
        return Result.error(
          mapOperationErrorDio(
            DioException(
              requestOptions: response.requestOptions,
              response: response,
              type: DioExceptionType.badResponse,
            ),
          ),
        );
      }
    } on DioException catch (dioError) {
      appLogger.e("DioError: $dioError");
      return Result.error(mapOperationErrorDio(dioError));
    } catch (e) {
      appLogger.e("Unexpected error: $e");
      return Result.error(
        OperationsError(
          type: ErrorType.unknownError,
          message: "Unexpected error: $e",
        ),
      );
    }
  }

  @override
  Future<Result<LoginApiModel, OperationsError>> login(
    LoginRequest credentials,
  ) async {
    return _safeRequest<LoginApiModel>(
      () => _dio.post('/api/auth/signin', data: credentials.toJson()),
      (json) => LoginApiModel.fromJson(json),
    );
  }

  @override
  Future<Result<void, OperationsError>> createAccount(
    CreateAccountApiModel data,
  ) async {
    return _safeRequest(
      () => _dio.post('/api/auth/signup', data: data.toJson()),
      (json) => {},
    );
  }

  @override
  Future<Result<void, OperationsError>> requestOTP(String email) async {
    return _safeRequest(
      () => _dio.post('/api/auth/resend-otp', data: {"email": email}),
      (_) => {},
    );
  }

  @override
  Future<Result<VerificationApiModelResponse, OperationsError>>
  verifyOTP(VerificationApiModel request) async {
    return _safeRequest(
      () => _dio.post('/api/auth/verify-otp', data: request.toJson()),
      (json) => VerificationApiModelResponse.fromJson(json),
    );
  }

  @override
  Future<Result<UserProfileApiModel, OperationsError>> setupAccount({
    required UserProfileRequest credentials,
  }) async {
    return _safeRequest(
      () => _dio.post('/api/profile/setup', data: credentials.toJson()),
      (json) => UserProfileApiModel.fromJson(json),
    );
  }

  @override
  Future<Result<UserProfileApiModel, OperationsError>> uploadAvatar(
    File? imageFile,
    String? assetPath,
  ) async {
    MultipartFile multipartFile;

    if (imageFile != null) {
      multipartFile = await MultipartFile.fromFile(
        imageFile.path,
        filename: imageFile.uri.pathSegments.last,
        contentType: MediaType("image", "jpeg"),
      );
    } else if (assetPath != null) {
      final bytes = await rootBundle.load(assetPath);
      multipartFile = MultipartFile.fromBytes(
        bytes.buffer.asUint8List(),
        filename: assetPath.split("/").last,
        contentType: MediaType("image", "png"), // or jpeg depending on asset
      );
    } else {
      throw ArgumentError("Either imageFile or assetPath must be provided");
    }

    final formData = FormData.fromMap({"file": multipartFile});

    return _safeRequest(
      () => _dio.post(
        '/api/profile/upload/avatar',
        data: formData,
        options: Options(contentType: "multipart/form-data"),
      ),
      (json) => UserProfileApiModel.fromJson(json),
    );
  }

  @override
  Future<Result<void, OperationsError>> forgotPassword({
    required String email,
    required String redirectUrl,
  }) async {
    return _safeRequest(
      () => _dio.post('/api/auth/forgot-password', data: {}),
      (json) => {},
    );
  }

  @override
  Future<Result<void, OperationsError>> resetPassword({
    required String email,
    required String token,
    required String newPassword,
  }) {
    return _safeRequest(
      () => _dio.post('/api/auth/reset-password', data: {}),
      (json) => {},
    );
  }

  @override
  Future<Result<void, OperationsError>> logout() async {
    return _safeRequest(() => _dio.post('/api/auth/logout'), (json) => {});
  }
}
