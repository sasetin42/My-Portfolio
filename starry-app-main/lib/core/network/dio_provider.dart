import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:starry_app/core/logger/logger.dart';

typedef DioHeader = String? Function();

class DioProvider {
  final Dio _dio;
 

  DioHeader? _dioHeaderProvider;

  set dioHeaderProvider(DioHeader header) {
    _dioHeaderProvider = header;
    appLogger.i('Successful set headers in dio = $header');
  }

  Dio get dio => _dio;

  DioProvider({String? baseUrl})
    : _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl ?? 'http://localhost:8080',
          connectTimeout: const Duration(seconds: 5),
          receiveTimeout: const Duration(seconds: 30),
          sendTimeout: const Duration(seconds: 20),
          headers: {'Content-Type': 'application/json'},
        ),
      ) {
    _dio.interceptors.addAll([

      PrettyDioLogger(
        request: true,
        error: true,
        requestBody: true,
        requestHeader: true,
        responseBody: true,
        responseHeader: true,
        compact: true,
        enabled: kDebugMode,
        maxWidth: 90
        // logPrint: (object) => debugPrint(object.toString()),
      ),
      // LogInterceptor(
      //   request: true,
      //   error: true,
      //   requestBody: true,
      //   requestHeader: true,
      //   responseBody: true,
      //   responseHeader: true,
      //   logPrint: (object) => debugPrint(object.toString()),
      // ),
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
}
