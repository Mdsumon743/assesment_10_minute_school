import 'package:dio/dio.dart';

import '../const/app_constants.dart';

/// Creates a standard Dio client attached to our mock API interceptor.
abstract final class DioClient {
  static Dio create({required Interceptor mockInterceptor}) {
    final dio = Dio(BaseOptions(baseUrl: AppConstants.mockBaseUrl));
    dio.interceptors.add(mockInterceptor);
    return dio;
  }
}
