import 'dart:io';
import 'package:dio/dio.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/cache/cache_service.dart';
import '../../../core/utilis/image_validator.dart';
import '../models/profile_model.dart';

class ProfileRepository {
  final Dio _dio;

  ProfileRepository({Dio? dio}) : _dio = dio ?? DioClient.dio;

  Future<ProfileModel> fetchProfile() async {
    try {
      final token = await CacheService.getToken();
      final response = await _dio.get(
        ApiEndpoints.profile,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      final profile = ProfileModel.fromJson(response.data['data']);

      await CacheService.saveProfile(response.data['data']);
      
      return profile;
    } catch (e) {
      final cachedProfile = await CacheService.getProfile();
      if (cachedProfile != null) {
        return ProfileModel.fromJson(cachedProfile);
      }
      throw 'fetch_profile_error';
    }

  }

  Future<ProfileModel> updateProfile({
    required String username,
    required String email,
    String? password,
    String? newPassword,
    String? newPasswordConfirmation,
    File? image,
  }) async {
    try {
      if (image != null) {
        ImageValidator.validate(image);
      }

      final formData = FormData.fromMap({
        'username': username,
        'email': email,
        if (password != null && password.isNotEmpty) 'password': password,
        if (newPassword != null && newPassword.isNotEmpty) 'new_password': newPassword,
        if (newPasswordConfirmation != null && newPasswordConfirmation.isNotEmpty) 'new_password_confirmation': newPasswordConfirmation,
        '_method': 'PUT',
        if (image != null)
          'image': await MultipartFile.fromFile(image.path),
      });

      final token = await CacheService.getToken();
      final response = await _dio.post(
        ApiEndpoints.updateProfile,
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      print('Update Profile Response: ${response.data}');

      final responseData = response.data;

      if (responseData is Map && responseData['status'] == 'fail') {
        String errorMessage = 'حدث خطأ أثناء تحديث الملف الشخصي';

        if (responseData['errors'] != null && responseData['errors'] is Map) {
          final errors = responseData['errors'] as Map;
          List<String> allErrors = [];
          errors.forEach((key, value) {
            if (value is List && value.isNotEmpty) {
              allErrors.add(value.first.toString());
            }
          });
          if (allErrors.isNotEmpty) {
            errorMessage = allErrors.join('\n');
          }
        } else if (responseData['message'] != null) {

          errorMessage = responseData['message'];
        }
        throw errorMessage;
      }

      if (responseData == null || responseData['data'] == null) {
        return await fetchProfile();
      }

      final profile = ProfileModel.fromJson(responseData['data']);

      await CacheService.saveProfile(responseData['data']);
      
      return profile;
    } on DioException catch (e) {
      final data = e.response?.data;
      String errorMessage = 'حدث خطأ أثناء تحديث الملف الشخصي';

      if (data is Map) {

        if (data['errors'] != null && data['errors'] is Map) {
          final errors = data['errors'] as Map;

          List<String> allErrors = [];
          errors.forEach((key, value) {
            if (value is List && value.isNotEmpty) {
              allErrors.add(value.first.toString());
            }
          });
          if (allErrors.isNotEmpty) {
            errorMessage = allErrors.join('\n');
          }
        } else if (data['message'] != null) {

          errorMessage = data['message'];
        }
      }
      throw errorMessage;
    } catch (e) {

      if (e is String) {
        rethrow;
      }
      throw 'حدث خطأ غير متوقع';
    }
  }
}
