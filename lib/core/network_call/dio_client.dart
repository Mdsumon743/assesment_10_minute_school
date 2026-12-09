import 'package:dio/dio.dart';

/// Factory for configuring the app's Dio HTTP client with the custom mock adapter.
abstract final class DioClient {
  static Dio create({required HttpClientAdapter adapter}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://mock.10minuteschool.local',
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
