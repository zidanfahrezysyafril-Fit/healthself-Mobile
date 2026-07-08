import 'package:dio/dio.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/api_exception.dart';
import '../models/mood_model.dart';

class MoodRemoteDataSource {
  final Dio _dio;

  MoodRemoteDataSource(this._dio);

  Future<List<MoodModel>> getMoods() async {
    try {
      final response = await _dio.get(ApiEndpoints.moods);
      final apiResponse = ApiResponse<List<MoodModel>>.fromJson(
        response.data,
        (json) => (json as List).map((e) => MoodModel.fromJson(e)).toList(),
      );
      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }
      return apiResponse.data!;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<MoodModel> addMood(MoodModel mood) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.moods,
        data: mood.toJson(),
      );
      final apiResponse = ApiResponse<MoodModel>.fromJson(
        response.data,
        (json) => MoodModel.fromJson(json as Map<String, dynamic>),
      );
      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }
      return apiResponse.data!;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Map<String, dynamic>> getStatistics() async {
    try {
      final response = await _dio.get(ApiEndpoints.moodStatistics);
      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (json) => json as Map<String, dynamic>,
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
