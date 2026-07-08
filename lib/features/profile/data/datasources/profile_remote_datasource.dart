import 'package:dio/dio.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/api_exception.dart';
import '../models/profile_model.dart';

class ProfileRemoteDataSource {
  final Dio _dio;

  ProfileRemoteDataSource(this._dio);

  Future<ProfileModel> getProfile() async {
    try {
      final response = await _dio.get(ApiEndpoints.profile);
      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (json) => json as Map<String, dynamic>,
      );
      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }
      final data = apiResponse.data!;
      return ProfileModel.fromJson(data['user'] ?? data, data['statistics'] ?? {});
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<ProfileModel> updateProfile(String name, String? email) async {
    try {
      final response = await _dio.put(ApiEndpoints.profile, data: {
        'name': name,
        'email': email,
      });
      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (json) => json as Map<String, dynamic>,
      );
      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }
      return ProfileModel.fromJson(apiResponse.data!, {});
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> updateAvatar(String avatarId) async {
    try {
      final response = await _dio.post(ApiEndpoints.updateAvatar, data: {
        'avatar_id': avatarId,
      });
      final apiResponse = ApiResponse<dynamic>.fromJson(
        response.data,
        (json) => json,
      );
      if (!apiResponse.success) {
        throw ApiException(apiResponse.message);
      }
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> changePassword(String currentPassword, String newPassword) async {
    try {
      final response = await _dio.post(ApiEndpoints.changePassword, data: {
        'old_password': currentPassword,
        'new_password': newPassword,
        'new_password_confirmation': newPassword,
      });
      final apiResponse = ApiResponse<dynamic>.fromJson(
        response.data,
        (json) => json,
      );
      if (!apiResponse.success) {
        throw ApiException(apiResponse.message);
      }
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
