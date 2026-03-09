// import 'dart:convert';
// import 'package:logging/logging.dart';
// import 'package:starry_app/features/authentication/data/models/login_api_model.dart';
// import 'package:starry_app/features/authentication/domain/model/request/login_request.dart';
// import 'package:starry_app/features/authentication/data/models/reset_password_api_model.dart';
// import 'package:http/http.dart' as http;
// import 'package:starry_app/features/authentication/data/models/verification_api_model.dart';
// import 'package:starry_app/core/errors/error.dart';
// import 'package:starry_app/core/errors/map_operation_error_http.dart';
// import 'package:starry_app/core/utils/result_explicit.dart';

// class AuthApiClient {
//   AuthApiClient({String? host, int? port})
//     : _host = host ?? "localhost",
//       _port = port ?? 8080;

//   final String _host;
//   final int _port;
//   final appLogger = Logger('AuthApiClient');

//   dynamic _tryDecodeBody(String body) {
//     if (body.isEmpty) return {}; // or null
//     try {
//       return jsonDecode(body);
//     } catch (_) {
//       return {}; // fallback if body isn’t valid JSON
//     }
//   }

//   Future<Result<LoginApiModel, OperationsError>> login(
//     LoginRequest credentials,
//   ) async {
//     final endpoint = '/api/auth/signin';
//     final baseUrl = '$_host:$_port';
//     final url = Uri.parse('$baseUrl$endpoint');
//     try {
//       final response = await http.post(
//         url,
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode(credentials.toJson()),
//       );
//       final json = jsonDecode(response.body);
//       appLogger.info(json);

//       if (response.statusCode == 200) {
//         appLogger.fine(LoginApiModel.fromJson(json));
//         return Result.ok(LoginApiModel.fromJson(json));
//       } else {
//         final errorMessage = response.statusCode == 422
//             ? "Incorrect Email or Password"
//             : json['msgText'];

//         // extract error message if available
//         // json['message'] ??
//         // json['error']?['message'] ??
//         // "Unexpected error occurred";
//         appLogger.warning(errorMessage);
//         return Result.error(
//           mapOperationError(
//             statusCode: response.statusCode,
//             message: errorMessage,
//           ),
//         );
//       }
//     } catch (e) {
//       appLogger.severe(e.toString());
//       return Result.error(
//         mapOperationError(statusCode: -1, message: 'Exception Error $e'),
//       );
//     }
//   }

//   Future<Result<void, OperationsError>> signup({
//     required String email,
//     required String password,
//   }) async {
//     final endpoint = '/api/auth/signup';
//     final baseUrl = '$_host:$_port$endpoint';
//     final url = Uri.parse(baseUrl);

//     final response = await http.post(
//       url,
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({"email": email, "password": password}),
//     );

//     final json = _tryDecodeBody(response.body);
//     appLogger.info(json);

//     try {
//       if (response.statusCode == 200) {
//         appLogger.fine('Signup Success');
//         return Result.ok(null);
//       } else {
//         final errorMessage = json["msgText"] ?? "Unknown Error";
//         appLogger.warning('Error Signup $errorMessage');
//         return Result.error(
//           mapOperationError(
//             statusCode: response.statusCode,
//             message: errorMessage,
//           ),
//         );
//       }
//     } catch (e) {
//       appLogger.severe(e.toString());
//       return Result.error(
//         mapOperationError(statusCode: -1, message: '$e'),
//       );
//     }
//   }

//   Future<Result<void, OperationsError>> requestOTP({
//     required String email,
//   }) async {
//     final endpoint = '/api/auth/resend-otp';
//     final baseUrl = '$_host:$_port$endpoint';
//     // final baseUrl = 'https://dev-sc-api.fusionbuild.tech';
//     final url = Uri.parse(baseUrl);

//     final response = await http.post(
//       url,
//       headers: {"Content-Type": 'application/json'},
//       body: jsonEncode({"email": email}),
//     );

//     final jsonResponse = _tryDecodeBody(response.body);

//     try {
//       if (response.statusCode == 200) {
//         appLogger.fine('Successful OTP Request');
//         return Result.ok(null);
//       } else {
//         final errorMessage = jsonResponse['msgText'];
//         appLogger.warning(errorMessage);
//         return Result.error(
//           mapOperationError(
//             statusCode: response.statusCode,
//             message: errorMessage,
//           ),
//         );
//       }
//     } catch (e) {
//       appLogger.severe(e.toString());
//       return Result.error(
//         mapOperationError(statusCode: -1, message: "$e"),
//       );
//     }
//   }

//   Future<Result<VerificationApiModelResponse, OperationsError>>
//   verifyOTP(VerificationApiModel request) async {
//     final endpoint = '/api/auth/verify-otp';
//     final baseUrl = '$_host:$_port$endpoint';
//     final url = Uri.parse(baseUrl);
//     //https://dev-sc-api.fusionbuild.tech/api/auth/verify-otp

//     final response = await http.post(
//       url,
//       headers: {"Content-Type": 'application/json'},
//       body: jsonEncode(request.toJson()),
//     );

//     final jsonResponse = _tryDecodeBody(response.body);

//     try {
//       if (response.statusCode == 200) {
//         appLogger.fine('Success Verification');
//         return Result.ok(
//           VerificationApiModelResponse.fromJson(jsonResponse),
//         );
//       } else {
//         final errorMessage = jsonResponse['msgText'];
//         appLogger.warning(errorMessage);
//         return Result.error(
//           mapOperationError(
//             statusCode: response.statusCode,
//             // message: errorMessage,
//           ),
//         );
//       }
//     } catch (e) {
//       appLogger.severe(e.toString());
//       return Result.error(
//         mapOperationError(statusCode: -1, message: '$e'),
//       );
//     }
//   }

//   Future<Result<void, OperationsError>> resetPassword({
//     required ResetPasswordApiModel credentials,
//   }) async {
//     final endpoint = '/api/auth/forgot-password';
//     final baseUrl = '$_host:$_port$endpoint';
//     final url = Uri.parse(baseUrl);

//     final response = await http.post(
//       url,
//       body: jsonEncode(credentials.toJson()),
//       headers: {"Content-Type": "application/json"},
//     );

//     final jsonResponse = jsonDecode(response.body);

//     try {
//       if (response.statusCode == 200) {
//         appLogger.fine('Successful Reset Password');
//         return Result.ok(null);
//       } else {
//         final errorMessage = jsonResponse['msgText'];
//         appLogger.warning(errorMessage);
//         return Result.error(
//           mapOperationError(
//             statusCode: response.statusCode,
//             message: errorMessage,
//           ),
//         );
//       }
//     } catch (e) {
//       appLogger.severe(e.toString());
//       return Result.error(
//         mapOperationError(statusCode: -1, message: "$e"),
//       );
//     }
//   }

//   Future<Result<void, OperationsError>> conFirmResetPassword({
//     required ResetPasswordApiModel credentials,
//   }) async {
//     final endpoint = '/api/auth/forgot-password';
//     final baseUrl = '$_host:$_port$endpoint';
//     final url = Uri.parse(baseUrl);

//     final response = await http.post(
//       url,
//       body: jsonEncode(credentials.toJson()),
//       headers: {"Content-Type": "application/json"},
//     );

//     final jsonResponse = jsonDecode(response.body);

//     try {
//       if (response.statusCode == 200) {
//         appLogger.fine('Success Confirmation Reset Password');
//         return Result.ok(null);
//       } else {
//         final errorMessage = jsonResponse['msgText'];
//         appLogger.warning(errorMessage);
//         return Result.error(
//           mapOperationError(
//             statusCode: response.statusCode,
//             message: errorMessage,
//           ),
//         );
//       }
//     } catch (e) {
//       appLogger.severe(e.toString());
//       return Result.error(
//         mapOperationError(statusCode: -1, message: "$e"),
//       );
//     }
//   }
// }
