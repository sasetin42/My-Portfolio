
enum ErrorType {
  badRequest,
  unauthorized,
  forbidden,
  notFound,
  unProcessableEntity,
  internalServerError,
  networkError,
  timeout,
  cancelled,
  unknownError,
}

class OperationsError {
  final ErrorType type;
  final String message; // User-friendly message
  final dynamic
  rawData; // Optional: full server payload (validation errors, etc.)
  final int? statusCode; // HTTP status code if available

  OperationsError({
    required this.type,
    required this.message,
    this.rawData,
    this.statusCode,
  });
  }