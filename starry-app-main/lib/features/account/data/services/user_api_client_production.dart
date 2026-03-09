import 'package:dio/dio.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/features/account/domain/models/profile_update_request.dart';
import 'package:starry_app/features/authentication/data/models/user_api_model.dart';
import 'package:starry_app/features/account/data/services/user_api_client.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/errors/map_operations_error_dio.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/authentication/data/models/user_profile_api_model.dart';

class UserApiClientProduction extends UserApiClient {
  final Dio _dio;
  
  UserApiClientProduction({required Dio dio}) : _dio = dio;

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
  Future<Result<UserApiModel, OperationsError>> getProfile() async {
    return _safeRequest(
      () => _dio.get('/api/profile/me'),
      (json) => UserApiModel.fromJson(json),
    );
  }


  @override
  Future<Result<UserProfileApiModel, OperationsError>> updateProfile(ProfileUpdateRequest updatedData) async {
    return _safeRequest(
      () => _dio.put('/api/profile', data: updatedData.toJson()),
      (json) => UserProfileApiModel.fromJson(json),
    );
  }
}
