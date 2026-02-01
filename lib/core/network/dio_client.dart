import 'package:dio/dio.dart';
import 'api_endpoints.dart';
import 'dio_interceptor.dart';

class DioClient {
  static final Dio dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        responseType: ResponseType.json,
        headers: {
          'Accept': 'application/json',
        },
        followRedirects: false,
        validateStatus: (status) => status != null && status < 500,
      ),

  )..interceptors.add(DioInterceptor());
}
