import '../../../../core/network/network_info.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../../domain/entities/article_entity.dart';
import '../../domain/repositories/article_repository.dart';
import '../datasources/article_remote_datasource.dart';
import '../models/article_model.dart';

const String _articlesCacheKey = 'ARTICLES_CACHE';

class ArticleRepositoryImpl implements ArticleRepository {
  final ArticleRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;
  final LocalCacheService _cacheService;

  ArticleRepositoryImpl(this._remoteDataSource, this._networkInfo, this._cacheService);

  @override
  Future<Map<String, dynamic>> getArticles({
    int page = 1,
    String search = '',
    String category = '',
  }) async {
    final isMainList = search.isEmpty && category.isEmpty && page == 1;

    if (await _networkInfo.isConnected) {
      try {
        final result = await _remoteDataSource.getArticles(page: page, search: search, category: category);
        if (isMainList) {
          final articles = result['articles'] as List<ArticleModel>;
          final jsonList = articles.map((e) => e.toJson()).toList();
          await _cacheService.saveCache(_articlesCacheKey, jsonList);
        }
        return result;
      } catch (e) {
        if (isMainList) {
          final cached = _getCachedArticles();
          if (cached != null) return {'articles': cached, 'has_more': false};
        }
        rethrow;
      }
    } else {
      if (isMainList) {
        final cached = _getCachedArticles();
        if (cached != null) return {'articles': cached, 'has_more': false};
      }
      throw Exception('Tidak ada koneksi internet dan tidak ada data cache.');
    }
  }

  @override
  Future<ArticleEntity> getArticleDetail(String slug) async {
    if (await _networkInfo.isConnected) {
      return await _remoteDataSource.getArticleDetail(slug);
    } else {
      final cachedList = _getCachedArticles();
      if (cachedList != null) {
        try {
          return cachedList.firstWhere((article) => article.slug == slug);
        } catch (_) {
          throw Exception('Artikel tidak ditemukan secara offline.');
        }
      }
      throw Exception('Tidak ada koneksi internet.');
    }
  }

  List<ArticleEntity>? _getCachedArticles() {
    final cache = _cacheService.getCache(_articlesCacheKey);
    if (cache != null && cache is List) {
      return cache.map((e) => ArticleModel.fromJson(e)).toList();
    }
    return null;
  }

  @override
  Future<void> toggleBookmark(String id) async {
    if (await _networkInfo.isConnected) {
      await _remoteDataSource.toggleBookmark(id);
    } else {
      throw Exception('Koneksi terputus. Tidak bisa menyimpan ke Bookmark.');
    }
  }
}
