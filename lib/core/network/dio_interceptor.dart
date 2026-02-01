import 'package:dio/dio.dart';
import '../cache/cache_service.dart';

class DioInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) {
    final token = CacheService.getToken();

    if (token != null &&
        !options.path.contains('login') &&
        !options.path.contains('register')) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    super.onRequest(options, handler);
  }
  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) {
    super.onError(err, handler);
  }
}
