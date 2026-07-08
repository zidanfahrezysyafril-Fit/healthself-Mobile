import '../../../auth/domain/entities/user_entity.dart';
import '../../../article/domain/entities/article_entity.dart';
export '../../../article/domain/entities/article_entity.dart';

class QuoteEntity {
  final String quote;
  final String author;

  const QuoteEntity({
    required this.quote,
    required this.author,
  });
}

class MoodEntity {
  final String emoji;
  final String label;
  final bool isTracked;

  const MoodEntity({
    required this.emoji,
    required this.label,
    required this.isTracked,
  });
}

class DashboardEntity {
  final UserEntity user;
  final List<ArticleEntity> latestArticles;
  final List<ArticleEntity> recommendedArticles;
  final QuoteEntity dailyQuote;
  final MoodEntity? moodToday;
  final Map<String, dynamic>? statistics;

  const DashboardEntity({
    required this.user,
    required this.latestArticles,
    required this.recommendedArticles,
    required this.dailyQuote,
    this.moodToday,
    this.statistics,
  });
}
