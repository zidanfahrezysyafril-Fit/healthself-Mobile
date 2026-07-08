import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/article_entity.dart';
import '../../../profile/presentation/providers/profile_provider.dart';
import 'article_provider.dart';

class BookmarkNotifier extends Notifier<List<ArticleEntity>> {
  @override
  List<ArticleEntity> build() {
    // In a real app, load from local storage (SharedPreferences / SQLite)
    // We will just initialize empty for now.
    return [];
  }

  Future<void> toggleBookmark(ArticleEntity article) async {
    final isBookmarked = state.any((a) => a.id == article.id);
    
    // Optimistic update
    if (isBookmarked) {
      state = state.where((a) => a.id != article.id).toList();
    } else {
      state = [...state, article];
    }
    
    try {
      final repository = ref.read(articleRepositoryProvider);
      await repository.toggleBookmark(article.id);
      
      // Update profile stats
      ref.read(profileProvider.notifier).fetchProfile();
    } catch (e) {
      // Revert if error
      if (isBookmarked) {
        state = [...state, article];
      } else {
        state = state.where((a) => a.id != article.id).toList();
      }
      rethrow;
    }
  }

  bool isBookmarked(String articleId) {
    return state.any((a) => a.id == articleId);
  }
}

final bookmarkProvider = NotifierProvider<BookmarkNotifier, List<ArticleEntity>>(() {
  return BookmarkNotifier();
});
