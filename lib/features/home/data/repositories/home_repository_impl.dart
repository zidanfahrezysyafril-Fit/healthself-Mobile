import '../../../../core/network/network_info.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../../domain/entities/home_entities.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_datasource.dart';
import '../models/home_models.dart';
import '../../../auth/data/models/user_model.dart';

const String _dashboardCacheKey = 'DASHBOARD_CACHE_V2';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  final LocalCacheService cacheService;

  HomeRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
    required this.cacheService,
  });

  @override
  Future<DashboardEntity> getDashboardData({bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cached = _getCachedDashboard();
      if (cached != null) {
        // Return cached immediately, but optionally could fetch in background
        return cached;
      }
    }

    if (await networkInfo.isConnected) {
      try {
        final dashboardData = await remoteDataSource.getDashboardData();
        await _updateCache(dashboardData);
        return dashboardData;
      } catch (e) {
        final cached = _getCachedDashboard();
        if (cached != null) return cached;
        rethrow;
      }
    } else {
      final cached = _getCachedDashboard();
      if (cached != null) return cached;
      throw Exception('Tidak ada koneksi internet dan tidak ada data cache.');
    }
  }

  Future<void> _updateCache(DashboardModel dashboardData) async {
    // We cannot easily cache DashboardEntity because we don't have a toJson for the entire structure yet
    // But since DashboardModel is returned from API, we can cache the raw JSON?
    // Wait, DashboardModel doesn't have a toJson. Let's just create a raw representation or parse it back.
    // A simpler approach for caching is to just cache the raw map from API if we were intercepting it,
    // or add a toJson() to DashboardModel. For now, since DashboardData is complex, 
    // let's cache it manually by adding a toJson() or just ignoring cache structure if it gets too complex.
    // We will write a simple manual serialization for DashboardModel.
    final cached = {
      'user': (dashboardData.user as UserModel).toJson(),
      'latest_articles': dashboardData.latestArticles.map((e) => (e as ArticleModel).toJson()).toList(),
      'recommended_articles': dashboardData.recommendedArticles.map((e) => (e as ArticleModel).toJson()).toList(),
      'daily_quote': (dashboardData.dailyQuote as QuoteModel).toJson(),
      'today_mood': dashboardData.moodToday != null ? (dashboardData.moodToday as MoodModel).toJson() : null,
      'statistics': dashboardData.statistics,
    };
    await cacheService.saveCache(_dashboardCacheKey, cached);
  }

  DashboardEntity? _getCachedDashboard() {
    final cache = cacheService.getCache(_dashboardCacheKey);
    if (cache != null) {
      try {
        return DashboardModel.fromJson(cache.cast<String, dynamic>());
      } catch (e) {
        return null;
      }
    }
    return null;
  }
}
