import 'package:dio/dio.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/api_exception.dart';
import '../models/article_model.dart';

class ArticleRemoteDataSource {
  final Dio _dio;

  ArticleRemoteDataSource(this._dio);

  Future<Map<String, dynamic>> getArticles({
    int page = 1,
    String search = '',
    String category = '',
  }) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.articles,
        queryParameters: {
          'page': page,
          if (search.isNotEmpty) 'search': search,
          if (category.isNotEmpty && category != 'Semua') 'category': category,
        },
      );
      
      final apiResponse = ApiResponse<List<dynamic>>.fromJson(
        response.data,
        (json) => json as List<dynamic>,
      );

      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }

      final dataList = apiResponse.data!;
      final articles = dataList.map((json) => ArticleModel.fromJson(json as Map<String, dynamic>)).toList();
      final meta = response.data['meta'] ?? {}; 
      final currentPage = meta['current_page'] ?? 1;
      final lastPage = meta['last_page'] ?? 1;
      
      return {
        'articles': articles,
        'has_more': currentPage < lastPage,
      };
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<ArticleModel> getArticleDetail(String slug) async {
    try {
      final response = await _dio.get(ApiEndpoints.articleDetail(slug));
      final apiResponse = ApiResponse<ArticleModel>.fromJson(
        response.data,
        (json) {
          final map = json as Map<String, dynamic>;
          return ArticleModel.fromJson(map['article'] as Map<String, dynamic>);
        },
      );
      if (!apiResponse.success || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }
      return apiResponse.data!;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> toggleBookmark(String id) async {
    try {
      await _dio.post(ApiEndpoints.toggleBookmark(id));
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
