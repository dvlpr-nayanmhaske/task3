import 'package:dio/dio.dart';
import 'package:ecom/core/network/auth_interceptor.dart';
import 'package:ecom/core/network/logger_interceptor.dart';

import 'error_interceptor.dart';

class ApiClient {
  late final Dio dio;

  ApiClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: "https://dummyjson.com",
        connectTimeout: const Duration(seconds: 200),
        receiveTimeout: const Duration(seconds: 200),
        headers: {"Content-Type": "application/json"},
      ),
    );

    dio.interceptors.addAll([
      LoggerInterceptor(),
      AuthInterceptor(),
      ErrorInterceptor(),
    ]);
  }
}
