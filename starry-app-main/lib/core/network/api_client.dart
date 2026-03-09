import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/features/authentication/data/models/user_api_model.dart';
import 'package:starry_app/features/authentication/data/models/user_profile_api_model.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/errors/map_operation_error_http.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:http_parser/http_parser.dart';

//utility functions for api header
typedef AuthHeader = String? Function();

class ApiClient {
  ApiClient({String? host, int? port})
    : _host = host ?? "localhost",
      _port = port ?? 8080;

  final String _host;
  final int _port;
  

  AuthHeader? _authHeaderProvider; // this is a function

  set authHeaderProvider(AuthHeader header) {
    _authHeaderProvider = header;
    appLogger.i('Successful set headers = $header');
  }

  Future<void> _authHeader(Map<String, String> headers) async {
    final header = _authHeaderProvider?.call();
    if (header != null) {
      headers['Authorization'] = header;
    }
    
  }

  // dynamic _tryDecodeBody(String body) {
  //   if (body.isEmpty) return {}; // or null
  //   try {
  //     return jsonDecode(body);
  //   } catch (_) {
  //     return {}; // fallback if body isn’t valid JSON
  //   }
  // }

  Future<Result<UserApiModel, OperationsError>> fetchProfile() async {
    final endpoint = '/api/profile/me';
    final baseUrl = '$_host:$_port$endpoint';
    final url = Uri.parse(baseUrl);
    final headers = <String, String>{"Content-Type": "application/json"};
    await _authHeader(headers); // attach Authorization if available
    appLogger.i('The header is = $headers');

    try {
      final response = await http.get(url, headers: headers);
      final jsonResponse = jsonDecode(response.body);

      if (response.statusCode == 200) {
        appLogger.f('Success Fetch Profile');
        final profile = UserApiModel.fromJson(jsonResponse);
        return Result.ok(profile);
      } else {
        final errorMessage = jsonResponse["msgText"] ?? "Unknown Error";
        appLogger.w(errorMessage);
        return Result.error(
          mapOperationError(statusCode: response.statusCode),
        );
      }
    } catch (e) {
      appLogger.w(e.toString());
      return Result.error(
        mapOperationError(statusCode: -1, message: 'Error Fetching Profile'),
      );
    }
  }

  Future<Result<UserProfileApiModel, OperationsError>> uploadAvatar(
    File imageFile,
  ) async {
    final endpoint = '/api/profile/upload/avatar';
    final baseUrl = '$_host:$_port$endpoint';
    final url = Uri.parse(baseUrl);

    try {
      final request = http.MultipartRequest('POST', url);
      await _authHeader(request.headers);

      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          imageFile.path,
          contentType: MediaType('image', 'jpeg'),
        ),
      );

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      final json = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final data = UserProfileApiModel.fromJson(json);
        appLogger.f('Success Upload Avatar');
        return Result.ok(data);
      } else {
        final String errorMessage = json['msgText'] ?? "Unknown Error";
        appLogger.w(errorMessage);
        return Result.error(
          mapOperationError(
            statusCode: response.statusCode,
            message: errorMessage,
          ),
        );
      }
    } catch (e) {
      appLogger.w(e.toString());
      return Result.error(
        mapOperationError(
          statusCode: -1,
          message: " exceptions to the avatar upload $e",
        ),
      );
    }
  }
}
