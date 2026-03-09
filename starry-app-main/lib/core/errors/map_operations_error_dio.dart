import 'package:dio/dio.dart';
import 'package:starry_app/core/errors/error.dart';


OperationsError mapOperationErrorDio(DioException dioError) {
  final response = dioError.response;

  // Handle network / Dio-level issues
  switch (dioError.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return OperationsError(
        type: ErrorType.timeout,
        message: "Connection timed out",
      );

    case DioExceptionType.connectionError:
      return OperationsError(
        type: ErrorType.networkError,
        message: "No internet connection",
      );

    case DioExceptionType.cancel:
      return OperationsError(
        type: ErrorType.cancelled,
        message: "Request cancelled",
      );

    case DioExceptionType.badResponse:
      final statusCode = response?.statusCode;
      final data = response?.data;
      final serverMsg = _extractServerMessage(data);

      switch (statusCode) {
        case 400:
          return OperationsError(
            type: ErrorType.badRequest,
            message: serverMsg ?? "Bad request",
            rawData: data,
            statusCode: statusCode,
          );
        case 401:
          return OperationsError(
            type: ErrorType.unauthorized,
            message: serverMsg ?? "Unauthorized",
            rawData: data,
            statusCode: statusCode,
          );
        case 403:
          return OperationsError(
            type: ErrorType.forbidden,
            message: serverMsg ?? "Forbidden",
            rawData: data,
            statusCode: statusCode,
          );
        case 404:
          return OperationsError(
            type: ErrorType.notFound,
            message: serverMsg ?? "Not Found",
            rawData: data,
            statusCode: statusCode,
          );
        case 422:
          return OperationsError(
            type: ErrorType.unProcessableEntity,
            message: serverMsg ?? "Unprocessable Entity",
            rawData: data,
            statusCode: statusCode,
          );
        case 500:
          return OperationsError(
            type: ErrorType.internalServerError,
            message: serverMsg ?? "Internal Server Error",
            rawData: data,
            statusCode: statusCode,
          );
        default:
          return OperationsError(
            type: ErrorType.unknownError,
            message: serverMsg ?? "Unknown server error",
            rawData: data,
            statusCode: statusCode,
          );
      }

    default:
      return OperationsError(
        type: ErrorType.unknownError,
        message: dioError.message ?? "Unexpected error",
      );
  }
}

String? _extractServerMessage(dynamic data) {
  if (data == null) return null;
  if (data is Map<String, dynamic>) {
    return data['msgText'] ?? data['error'] ?? data['detail'];
  }
  if (data is String) return data;
  return null;
}
