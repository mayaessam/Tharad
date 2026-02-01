import 'dart:io';
import 'package:dio/dio.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/cache/cache_service.dart';
import '../../../core/utilis/image_validator.dart';

class AuthRepository {
  final Dio _dio;

  AuthRepository({Dio? dio}) : _dio = dio ?? DioClient.dio;

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      print('AuthRepository: Attempting login for $email');
      final response = await _dio.post(
        ApiEndpoints.login,
        data: {
          'email': email,
          'password': password,
        },
        options: Options(
            validateStatus: (status) => status != null && status < 500),
      );

      print('AuthRepository: Response status = ${response.statusCode}');
      print('AuthRepository: Response data = ${response.data}');

      final statusCode = response.statusCode;
      final data = response.data;

      if (statusCode == 200 && data['status'] == 'success') {
        final token = data['data']['token'];
        if (token != null) {
          await CacheService.saveToken(token);
          return {'status': 'success', 'data': data['data']};
        }
      }

      
      throw data['message'] ?? 'خطأ في تسجيل الدخول';
    } on DioException catch (e) {

      if (e.type == DioExceptionType.connectionTimeout || 
          e.type == DioExceptionType.receiveTimeout) {
        throw 'انتهت مهلة الاتصال. تحقق من اتصالك بالإنترنت';
      } else if (e.type == DioExceptionType.connectionError) {
        throw 'فشل الاتصال بالخادم. تحقق من اتصالك بالإنترنت';
      } else if (e.response?.data != null && e.response?.data['message'] != null) {
        throw e.response?.data['message'];
      }
      throw 'حدث خطأ في الاتصال';
    } catch (e) {
      throw 'حدث خطأ غير متوقع';
    }
  }

  Future<Map<String, dynamic>> register({
    required String username,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? imagePath,
  }) async {
    try {
      if (imagePath != null) {
        ImageValidator.validate(File(imagePath));
      }

      final formData = FormData.fromMap({
        'username': username,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
        if (imagePath != null)
          'image': await MultipartFile.fromFile(imagePath),
      });

      final response = await _dio.post(
        ApiEndpoints.register,
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );
      
      final data = response.data;
      if (data['status'] == 'success' || response.statusCode == 200 || response.statusCode == 201) {
          return data['data'] ?? {}; 
      }
      
      throw data['message'] ?? 'register_error';

    } on DioException catch (e) {
      final data = e.response?.data;
      String errorMessage = 'register_error';

      if (data is Map && data['message'] != null) {
        errorMessage = data['message'];
      } else if (data is Map && data['error'] != null) {
         if (data['error'] is Map) {

             errorMessage = (data['error'] as Map).values.first[0];
         } else {
             errorMessage = data['error'];
         }
      } else if (data is String) {
        errorMessage = data;
      }
      throw errorMessage;
    } catch (e) {
       throw e.toString();
    }
  }

  Future<void> verifyOtp({required String otp, required String email}) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.verifyOtp,
        data: {
          'otp': otp,
          'email': email,
        },
      );

      print(response.data);
      
      final data = response.data;
      
      if (data['status'] == 'success') {
        return;
      }
      
      throw data['message'] ?? 'otp_error';

    } on DioException catch (e) {
      final data = e.response?.data;
      String errorMessage = 'otp_error_msg';
      if (data is Map && data['message'] != null) {
        errorMessage = data['message'];
      }
      throw errorMessage;
    }
  }
}
