import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/features/authentication/data/models/login_api_model.dart';
import 'package:starry_app/features/authentication/domain/model/request/login_request.dart';
import 'package:starry_app/features/authentication/data/models/reset_password_api_model.dart';
import 'package:starry_app/features/authentication/data/models/verification_api_model.dart';
import 'package:starry_app/features/authentication/domain/model/request/user_profile_request.dart';
import 'package:starry_app/features/authentication/data/models/user_profile_api_model.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/errors/map_operations_error_dio.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:http_parser/http_parser.dart';

typedef HeaderDio = String? Function();

class AuthApiClientDio {
  final Dio _dio;

  HeaderDio? _dioHeaderProvider;

  set dioHeaderProvider(HeaderDio header) {
    _dioHeaderProvider = header;
    appLogger.i('Successful set headers in dio = $header');
  }

  AuthApiClientDio({String? baseUrl})
    : _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl ?? "http://localhost:8080",
          connectTimeout: const Duration(seconds: 5),
          sendTimeout: const Duration(seconds: 20),
          receiveTimeout: const Duration(seconds: 30),
          headers: {"Content-Type": "application/json"},
        ),
      ) {
    _dio.interceptors.addAll([
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        logPrint: (object) => appLogger.i(object),
      ),
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = _dioHeaderProvider?.call();
          if (token != null) {
            options.headers['Authorization'] = token;
          }
          return handler.next(options);
        },
      ),
    ]);
  }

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
      appLogger.w("DioError: $dioError");
      return Result.error(mapOperationErrorDio(dioError));
    } catch (e) {
      appLogger.w("Unexpected error: $e");
      return Result.error(
        OperationsError(
          type: ErrorType.unknownError,
          message: "Unexpected error: $e",
        ),
      );
    }
  }

  Future<Result<LoginApiModel, OperationsError>> login(
    LoginRequest credentials,
  ) {
    return _safeRequest(
      () => _dio.post('/api/auth/signin', data: credentials.toJson()),
      (json) => LoginApiModel.fromJson(json),
    );
  }

  Future<Result<void, OperationsError>> signup({
    required String email,
    required String password,
  }) {
    return _safeRequest(
      () => _dio.post(
        '/api/auth/signup',
        data: {"email": email, "password": password},
      ),
      (_) {},
    );
  }

  Future<Result<void, OperationsError>> requestOTP({
    required String email,
  }) {
    return _safeRequest(
      () => _dio.post('/api/auth/resend-otp', data: {"email": email}),
      (_) {},
    );
  }

  Future<Result<VerificationApiModelResponse, OperationsError>>
  verifyOTP(VerificationApiModel request) {
    return _safeRequest(
      () => _dio.post('/api/auth/verify-otp', data: request.toJson()),
      (json) => VerificationApiModelResponse.fromJson(json),
    );
  }

  Future<Result<void, OperationsError>> resetPassword({
    required ResetPasswordApiModel credentials,
  }) {
    return _safeRequest(
      () => _dio.post('/api/auth/forgot-password', data: credentials.toJson()),
      (_) {},
    );
  }

  Future<Result<void, OperationsError>> confirmResetPassword({
    required ResetPasswordApiModel credentials,
  }) {
    return _safeRequest(
      () => _dio.post('/api/auth/forgot-password', data: credentials.toJson()),
      (_) {},
    );
  }



  Future<Result<UserProfileApiModel, OperationsError>> setupAccount({
    required UserProfileRequest credentials,
  }) {
    return _safeRequest(
      () => _dio.post('/api/profile/setup', data: credentials.toJson()),
      (json) => UserProfileApiModel.fromJson(json),
    );
  }

  Future<Result<UserProfileApiModel, OperationsError>> uploadAvatar({
    File? imageFile,
    String? assetPath,
  }) async {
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
}
