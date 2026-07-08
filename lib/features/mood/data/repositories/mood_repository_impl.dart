import '../../../../core/network/network_info.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../../domain/entities/mood_entity.dart';
import '../../domain/repositories/mood_repository.dart';
import '../datasources/mood_remote_datasource.dart';
import '../models/mood_model.dart';

const String _moodsCacheKey = 'MOODS_CACHE';
const String _moodStatsCacheKey = 'MOOD_STATS_CACHE';

class MoodRepositoryImpl implements MoodRepository {
  final MoodRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;
  final LocalCacheService _cacheService;

  MoodRepositoryImpl(this._remoteDataSource, this._networkInfo, this._cacheService);

  @override
  Future<List<MoodEntity>> getMoods() async {
    if (await _networkInfo.isConnected) {
      try {
        final moods = await _remoteDataSource.getMoods();
        final jsonList = moods.map((e) => e.toJson()).toList();
        await _cacheService.saveCache(_moodsCacheKey, jsonList);
        return moods;
      } catch (e) {
        final cached = _getCachedMoods();
        if (cached != null) return cached;
        rethrow;
      }
    } else {
      final cached = _getCachedMoods();
      if (cached != null) return cached;
      throw Exception('Tidak ada koneksi internet dan tidak ada data cache.');
    }
  }

  @override
  Future<MoodEntity> addMood(MoodEntity mood) async {
    if (await _networkInfo.isConnected) {
      final newMood = await _remoteDataSource.addMood(
        MoodModel(
          id: mood.id,
          emoji: mood.emoji,
          label: mood.label,
          notes: mood.notes,
          sleepHours: mood.sleepHours,
          activities: mood.activities,
          stressLevel: mood.stressLevel,
          date: mood.date,
        ),
      );
      // Append to cache
      final cached = _getCachedMoods();
      if (cached != null) {
        final jsonList = [newMood, ...cached].map((e) => (e as MoodModel).toJson()).toList();
        await _cacheService.saveCache(_moodsCacheKey, jsonList);
      }
      return newMood;
    } else {
      throw Exception('Tidak ada koneksi internet untuk menambahkan mood.');
    }
  }

  @override
  Future<Map<String, dynamic>> getStatistics() async {
    if (await _networkInfo.isConnected) {
      try {
        final stats = await _remoteDataSource.getStatistics();
        await _cacheService.saveCache(_moodStatsCacheKey, stats);
        return stats;
      } catch (e) {
        final cached = _cacheService.getCache(_moodStatsCacheKey);
        if (cached != null) return Map<String, dynamic>.from(cached);
        rethrow;
      }
    } else {
      final cached = _cacheService.getCache(_moodStatsCacheKey);
      if (cached != null) return Map<String, dynamic>.from(cached);
      throw Exception('Tidak ada koneksi internet dan tidak ada data cache.');
    }
  }

  List<MoodEntity>? _getCachedMoods() {
    final cache = _cacheService.getCache(_moodsCacheKey);
    if (cache != null && cache is List) {
      return cache.map((e) => MoodModel.fromJson(e)).toList();
    }
    return null;
  }
}
