import '../entities/article_entity.dart';
import '../repositories/article_repository.dart';

class GetArticleDetailUseCase {
  final ArticleRepository repository;

  GetArticleDetailUseCase(this.repository);

  Future<ArticleEntity> execute(String slug) {
    return repository.getArticleDetail(slug);
  }
}
