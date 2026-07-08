import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/article_entity.dart';
import '../../domain/usecases/get_article_detail_usecase.dart';
import 'article_provider.dart';

final getArticleDetailUseCaseProvider = Provider<GetArticleDetailUseCase>((ref) {
  return GetArticleDetailUseCase(ref.watch(articleRepositoryProvider));
});

final articleDetailProvider = FutureProvider.family<ArticleEntity, String>((ref, slug) async {
  final useCase = ref.read(getArticleDetailUseCaseProvider);
  return useCase.execute(slug);
});
