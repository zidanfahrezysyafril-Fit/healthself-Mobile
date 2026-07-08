import 'package:dio/dio.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_response.dart';
import '../models/home_models.dart';

class HomeRemoteDataSource {
  final Dio _dio;

  HomeRemoteDataSource(this._dio);

  Future<DashboardModel> getDashboardData() async {
    try {
      final response = await _dio.get(ApiEndpoints.dashboard);
      final apiResponse = ApiResponse<DashboardModel>.fromJson(
        response.data,
        (json) => DashboardModel.fromJson(json as Map<String, dynamic>),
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
