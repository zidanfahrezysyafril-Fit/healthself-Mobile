import 'package:dio/dio.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/api_exception.dart';
import '../models/chat_message_model.dart';

class AiChatRemoteDataSource {
  final Dio _dio;

  AiChatRemoteDataSource(this._dio);

  Future<List<ChatMessageModel>> getChatHistory() async {
    try {
      final response = await _dio.get(ApiEndpoints.chatHistory);
      final apiResponse = ApiResponse<List<ChatMessageModel>>.fromJson(
        response.data,
        (json) => (json as List).map((e) => ChatMessageModel.fromJson(e)).toList(),
      );
      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }
      return apiResponse.data!;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        // Return empty if endpoint not found or history empty
        return [];
      }
      throw ApiException.fromDioError(e);
    }
  }

  Future<ChatMessageModel> sendMessage(String message) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.chat,
        data: {'message': message},
      );
      final apiResponse = ApiResponse<ChatMessageModel>.fromJson(
        response.data,
        (json) => ChatMessageModel.fromJson(json as Map<String, dynamic>),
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
