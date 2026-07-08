class ApiEndpoints {
  ApiEndpoints._();

  // Authentication
  static const String login = '/api/auth/login';
  static const String register = '/api/auth/register';
  static const String logout = '/api/auth/logout';
  static const String logoutAll = '/api/auth/logout-all';

  // Dashboard
  static const String dashboard = '/api/dashboard';

  // Mood
  static const String moods = '/api/moods';
  static const String moodStatistics = '/api/moods/statistics';

  // Article
  static const String articles = '/api/articles';
  static const String popularArticles = '/api/articles/popular';
  static const String recommendedArticles = '/api/articles/recommended';
  static String articleDetail(String slug) => '/api/articles/$slug';
  static String toggleBookmark(String id) => '/api/articles/$id/bookmark';

  // Profile
  static const String profile = '/api/profile';
  static const String updateAvatar = '/api/profile/avatar';
  static const String changePassword = '/api/profile/change-password';

  // AI Chat
  static const String chatHistory = '/api/chat/history';
  static const String chat = '/api/chat/send';
}
