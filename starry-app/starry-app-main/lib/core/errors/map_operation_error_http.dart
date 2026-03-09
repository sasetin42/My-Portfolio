import 'package:starry_app/core/errors/error.dart';
// enum ErrorType {
//   badRequest,
//   forbidden,
//   notFound,
//   unProcessableEntity,
//   internalServerError,
//   unknownError,
// }

// class OperationsError {
//   final ErrorType type;
//   final String message;
//   OperationsError(this.type, this.message);
// }

OperationsError mapOperationError({required int statusCode, String? message}) {
  switch (statusCode) {
    case 400:
      return OperationsError(
        statusCode: statusCode,
        type: ErrorType.badRequest,
        message: message ?? "Bad request",
      );
    case 403:
      return OperationsError(
        statusCode: statusCode,
        type: ErrorType.forbidden,
        message: message ?? "Forbidden",
      );
    case 404:
      return OperationsError(
        statusCode: statusCode,
        type: ErrorType.notFound,
        message: message ?? "Not Found",
      );
    case 422:
      return OperationsError(
        statusCode: statusCode,
        type: ErrorType.unProcessableEntity,
        message: message ?? "Unprocessable Entity",
      );
    case 500:
      return OperationsError(
        statusCode: statusCode,
        type: ErrorType.internalServerError,
        message: message ?? "Internal Server Error",
      );
    default:
      return OperationsError(
        statusCode: statusCode,
        type: ErrorType.unknownError,
        message: message ?? 'Unknown error!',
      );
  }
}
