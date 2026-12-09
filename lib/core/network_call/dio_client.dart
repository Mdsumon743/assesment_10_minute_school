import 'package:dio/dio.dart';

import '../const/app_constants.dart';

/// Factory for configuring the app's Dio HTTP client with the custom mock adapter.
abstract final class DioClient {
  static Dio create({required HttpClientAdapter adapter}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.mockBaseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: const <String, String>{
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );
    dio.httpClientAdapter = adapter;
    return dio;
  }
}
