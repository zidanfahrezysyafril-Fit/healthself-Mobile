import '../../domain/entities/home_entities.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../article/data/models/article_model.dart';
export '../../../article/data/models/article_model.dart';

class QuoteModel extends QuoteEntity {
  const QuoteModel({
    required super.quote,
    required super.author,
  });

  factory QuoteModel.fromJson(Map<String, dynamic> json) {
    return QuoteModel(
      quote: json['quote']?.toString() ?? '',
      author: json['author']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'quote': quote,
      'author': author,
    };
  }
}

class MoodModel extends MoodEntity {
  const MoodModel({
    required super.emoji,
    required super.label,
    required super.isTracked,
  });

  factory MoodModel.fromJson(Map<String, dynamic> json) {
    return MoodModel(
      emoji: json['emoji']?.toString() ?? '🙂',
      label: json['label']?.toString() ?? 'Biasa Saja',
      isTracked: json['is_tracked'] == true || json['is_tracked'] == 1 || json['is_tracked'] == '1',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'emoji': emoji,
      'label': label,
      'is_tracked': isTracked,
    };
  }
}

class DashboardModel extends DashboardEntity {
  const DashboardModel({
    required super.user,
    required super.latestArticles,
    required super.recommendedArticles,
    required super.dailyQuote,
    super.moodToday,
    super.statistics,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      user: UserModel.fromJson(json['user'] ?? {}),
      latestArticles: (json['latest_articles'] as List?)
              ?.map((e) => ArticleModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      recommendedArticles: (json['recommended_articles'] as List?)
              ?.map((e) => ArticleModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      dailyQuote: QuoteModel.fromJson(json['daily_quote'] ?? {}),
      moodToday: json['today_mood'] != null ? MoodModel.fromJson(json['today_mood']) : null,
      statistics: json['statistics'] as Map<String, dynamic>?,
    );
  }
}
