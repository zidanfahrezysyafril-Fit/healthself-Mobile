import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/article_entity.dart';
import '../../data/datasources/article_remote_datasource.dart';
import '../../data/repositories/article_repository_impl.dart';
import '../../domain/repositories/article_repository.dart';
import '../../domain/usecases/get_articles_usecase.dart';

// Dependencies
import '../../../../core/network/network_info.dart';
import '../../../../core/storage/local_cache_service.dart';

final articleRemoteDataSourceProvider = Provider<ArticleRemoteDataSource>((ref) {
  return ArticleRemoteDataSource(ref.watch(dioProvider));
});

final articleRepositoryProvider = Provider<ArticleRepository>((ref) {
  return ArticleRepositoryImpl(
    ref.watch(articleRemoteDataSourceProvider),
    ref.watch(networkInfoProvider),
    ref.watch(localCacheServiceProvider),
  );
});

final getArticlesUseCaseProvider = Provider<GetArticlesUseCase>((ref) {
  return GetArticlesUseCase(ref.watch(articleRepositoryProvider));
});

// State definitions
sealed class ArticleState { const ArticleState(); }
class ArticleInitial extends ArticleState { const ArticleInitial(); }
class ArticleLoading extends ArticleState { const ArticleLoading(); }
class ArticleError extends ArticleState { 
  final String message; 
  const ArticleError(this.message); 
}
class ArticleLoaded extends ArticleState {
  final List<ArticleEntity> articles;
  final bool hasMore;
  final bool isLoadingMore;

  const ArticleLoaded({
    required this.articles,
    required this.hasMore,
    this.isLoadingMore = false,
  });
}

// Notifier
class ArticleNotifier extends Notifier<ArticleState> {
  int _currentPage = 1;
  String _currentSearch = '';
  String _currentCategory = 'Semua';

  @override
  ArticleState build() {
    Future.microtask(() => loadArticles());
    return const ArticleInitial();
  }

  Future<void> loadArticles({
    String? search,
    String? category,
    bool isRefresh = false,
  }) async {
    if (search != null) _currentSearch = search;
    if (category != null) _currentCategory = category == 'Semua' ? '' : category;
    
    if (isRefresh) {
      _currentPage = 1;
    }

    state = const ArticleLoading();

    try {
      final useCase = ref.read(getArticlesUseCaseProvider);
      final result = await useCase.execute(
        page: _currentPage,
        search: _currentSearch,
        category: _currentCategory,
      );

      final articles = result['articles'] as List<ArticleEntity>;
      final hasMore = result['has_more'] as bool;

      state = ArticleLoaded(
        articles: articles,
        hasMore: hasMore,
      );
    } catch (e) {
      state = ArticleError(e.toString());
    }
  }

  Future<void> loadMore() async {
    final currentState = state;
    if (currentState is! ArticleLoaded || !currentState.hasMore || currentState.isLoadingMore) {
      return;
    }

    state = ArticleLoaded(
      articles: currentState.articles,
      hasMore: currentState.hasMore,
      isLoadingMore: true,
    );

    try {
      _currentPage++;
      final useCase = ref.read(getArticlesUseCaseProvider);
      final result = await useCase.execute(
        page: _currentPage,
        search: _currentSearch,
        category: _currentCategory,
      );

      final newArticles = result['articles'] as List<ArticleEntity>;
      final hasMore = result['has_more'] as bool;

      state = ArticleLoaded(
        articles: [...currentState.articles, ...newArticles],
        hasMore: hasMore,
        isLoadingMore: false,
      );
    } catch (e) {
      _currentPage--;
      state = ArticleLoaded(
        articles: currentState.articles,
        hasMore: currentState.hasMore,
        isLoadingMore: false,
      );
      // Could show snackbar error here
    }
  }
}

final articleProvider = NotifierProvider<ArticleNotifier, ArticleState>(() {
  return ArticleNotifier();
});
