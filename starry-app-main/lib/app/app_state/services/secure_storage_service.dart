import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/errors/map_operation_error_http.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/core/utils/result.dart';

///implement secure storage service
///library help to secure the tokens or any sensitive data
///it will encrypt then stored to the hardware device

///Singleton
class SecureStorageService {
  SecureStorageService._internal();

  ///static, the field/method belongs to the class itself, not instances
  static final SecureStorageService _instance =
      SecureStorageService._internal();

  ///factory doesnt create new object its commonly used in Singleton, cached objects
  ///required return objects
  factory SecureStorageService() {
    return _instance;
  }

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  // static const String _tokenKey = 'JWToken';
  // // static const String _authStatusKey = 'StatusKey';
  // // static const String _emailKey = 'EmailKey';
  static const String _session = 'Sessioonnnn';

  // String get token => _tokenKey;
  // String get authStatusKey => _authStatusKey;
  // String get emailKey => _emailKey;
  String get sessionKey => _session;

  Future<Result<void, OperationsError>> saveData({
    required String key,
    required String value,
  }) async {
    try {
      final result = await _secureStorage.write(key: key, value: value);
      appLogger.f('Success save data : $value');
      return Result.ok(result);
    } catch (e) {
      appLogger.e(e.toString());
      return Result.error(mapOperationError(statusCode: -1, message: '$e'));
    }
  }

  Future<Result<void, OperationsError>> deleteData({
    required String key,
  }) async {
    try {
      final result = await _secureStorage.delete(key: key);
      appLogger.f('Success delete data');
      return Result.ok(result);
    } catch (e) {
      appLogger.e(e.toString());
      return Result.error(mapOperationError(statusCode: -1, message: '$e'));
    }
  }

  Future<Result<String?, OperationsError>> readData({
    required String key,
  }) async {
    try {
      final result = await _secureStorage.read(key: key);
      appLogger.f('Success read data = $result');
      return Result.ok(result);
    } catch (e) {
      appLogger.e(e.toString());
      return Result.error(mapOperationError(statusCode: -1, message: '$e'));
    }
  }

  // Write any type
  Future<void> write<T>({required String key, required T value}) async {
    String data;
    if (value is String || value is num || value is bool) {
      data = value.toString();
    } else {
      // For Map/List or model object
      data = jsonEncode(value);
    }
    appLogger.i("stored data in secure storage: $data");

    await _secureStorage.write(key: key, value: data);
  }

  // Read any type
  Future<T?> read<T>({
    required String key,
    T Function(Map<String, dynamic>)? fromJson,
  }) async {
    final raw = await _secureStorage.read(key: key);
    if (raw == null) return null;

    if (T == String) {
      appLogger.i("Read in secure storage: $raw");
      return raw as T;
    }
    

    if (fromJson != null) {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      appLogger.i("Read in secure storage: $map");
      return fromJson(map);
    }

    throw Exception('Cannot decode type $T from storage');
  }

  Future<void> delete({required String key}) async {
    appLogger.w("Deleted Data From Secure Storage");
    await _secureStorage.delete(key: key);
  }
}
