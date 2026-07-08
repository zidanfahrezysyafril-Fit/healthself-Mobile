import 'package:dio/dio.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../models/authentication_model.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource(this.dio);

  Future<AuthenticationModel> login(String email, String password) async {
    try {
      final response = await dio.post(ApiEndpoints.login, data: {
        'email': email,
        'password': password,
      });
      final apiResponse = ApiResponse<AuthenticationModel>.fromJson(
        response.data,
        (json) => AuthenticationModel.fromJson(json as Map<String, dynamic>),
      );
      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }
      return apiResponse.data!;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<AuthenticationModel> register(String name, String email, String password) async {
    try {
      final response = await dio.post(ApiEndpoints.register, data: {
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': password,
      });
      final apiResponse = ApiResponse<AuthenticationModel>.fromJson(
        response.data,
        (json) => AuthenticationModel.fromJson(json as Map<String, dynamic>),
      );
      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }
      return apiResponse.data!;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> logout() async {
    try {
      await dio.post(ApiEndpoints.logout);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<UserModel> getProfile() async {
    try {
      final response = await dio.get(ApiEndpoints.profile);
      final apiResponse = ApiResponse<UserModel>.fromJson(
        response.data,
        (json) => UserModel.fromJson(json as Map<String, dynamic>),
      );
      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }
      return apiResponse.data!;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
