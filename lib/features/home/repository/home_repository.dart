import 'package:dio/dio.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/cache/cache_service.dart';
import '../models/home_model.dart';

class HomeRepository {
  final Dio _dio;

  HomeRepository({Dio? dio}) : _dio = dio ?? DioClient.dio;

  Future<HomeModel> fetchHomeData() async {
    try {
      final token = await CacheService.getToken();
      print('HomeRepository: token = $token');
      final response = await _dio.get(
        ApiEndpoints.home,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      print('HomeRepository: response = ${response.data}');

      final json = response.data is Map && response.data['data'] != null 
          ? response.data['data'] 
          : response.data;
      return HomeModel.fromJson(json);
    } catch (e) {
      print('HomeRepository Error: $e');
      if (e is DioException) {
        print('HomeRepository DioError: ${e.response?.data}');
      }
      throw 'fetch_home_error';
    }
  }
}
