import '../repositories/article_repository.dart';

class GetArticlesUseCase {
  final ArticleRepository repository;

  GetArticlesUseCase(this.repository);

  Future<Map<String, dynamic>> execute({
    int page = 1,
    String search = '',
    String category = '',
  }) {
    return repository.getArticles(page: page, search: search, category: category);
  }
}
