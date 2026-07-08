import '../entities/article_entity.dart';

abstract class ArticleRepository {
  Future<Map<String, dynamic>> getArticles({
    int page = 1,
    String search = '',
    String category = '',
  });
  
  Future<ArticleEntity> getArticleDetail(String slug);
  Future<void> toggleBookmark(String id);
}
