import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/core/network/dio_provider.dart';
import 'package:starry_app/app/app_state/services/secure_storage_service.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/authentication/domain/model/auth_session_model.dart';

class AuthSessionManager {
  final DioProvider _dioProvider;
  String? _token;

  final SecureStorageService _localStorage;

  AuthSessionManager({
    required SecureStorageService localStorage,
    required DioProvider dioProvider,
  }) : _localStorage = localStorage,
       _dioProvider = dioProvider {
    _dioProvider.dioHeaderProvider = _setDioHeader;
  }

  Future<bool> hasSession() async {
    final session = await _localStorage.read<AuthSessionModel>(
      key: _localStorage.sessionKey,
      fromJson: (json) => AuthSessionModel.fromJson(json),
    );

    if (session != null) {
      appLogger.i("$session");
      _token = session.token;
      _setDioHeader();
      return true;
    } else {
      appLogger.w('No stored token found');
      _token = null;
      return false;
    }
  }

  Future<void> setSession(AuthSessionModel session) async {
    // Save session object
    _token = session.token;
    await _localStorage.write<AuthSessionModel>(
      key: _localStorage.sessionKey,
      value: session, // pass the model directly
    );

    _setDioHeader(); // update Dio headers
    appLogger.i('Session saved: $session');
    appLogger.i('Current token: $_token');
  }

  Future<void> clearSession() async {
    _token = null;
    await _localStorage.delete(key: _localStorage.sessionKey);    
    _setDioHeader();
    appLogger.w('Session cleared');
    appLogger.w('Token after clear: $_token');
  }

  Future<AuthSessionModel?> getSession() async {
    try {
      final session = await _localStorage.read<AuthSessionModel>(
        key: _localStorage.sessionKey,
        fromJson: (json) => AuthSessionModel.fromJson(json),
      );

      if (session == null) {
        appLogger.w('No stored session found');
        _token = null;
        _setDioHeader();
        return null;
      }

      // Update internal token for Dio
      _token = session.token;
      _setDioHeader();

      appLogger.i('Restored session: $session');
      return session;
    } catch (e) {
      appLogger.e('Failed to restore session: $e');
      _token = null;
      _setDioHeader();
      return null;
    }
  }

  Future<bool> restoreToken() async {
    final storedToken = await _localStorage.readData(key: 'auth-token');

    switch (storedToken) {
      case Ok():
        if (storedToken.value == null || storedToken.value!.isEmpty) {
          appLogger.w('No stored token found');
          _token = null;
          return false;
        }
        _token = storedToken.value;
        _setDioHeader();
        appLogger.i('Stored token is $_token');
        return true;
      case Error():
        _token = null;
        appLogger.w('No stored token');
        appLogger.i("Token value: ${_setDioHeader()}");
        return false;
    }
  }

  Future<void> setToken(String token) async {
    _token = token;
    await _localStorage.saveData(key: 'auth-token', value: token);
    _setDioHeader();
    appLogger.i('Token is saved: $token');
    appLogger.i("Token value: ${_setDioHeader()}");
  }

  Future<void> clearToken() async {
    _token = null;
    await _localStorage.deleteData(key: 'auth-token');
    _setDioHeader();
    appLogger.w('Token Cleared');
    appLogger.w("Token value: ${_setDioHeader()}");
  }

  String? _setDioHeader() {
    appLogger.i('Bearer $_token');
    return _token != null ? 'Bearer $_token' : null;
  }
}
