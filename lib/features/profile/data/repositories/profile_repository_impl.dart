import '../../../../core/network/network_info.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';
import '../models/profile_model.dart';

const String _profileCacheKey = 'PROFILE_CACHE';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;
  final LocalCacheService _cacheService;

  ProfileRepositoryImpl(this._remoteDataSource, this._networkInfo, this._cacheService);

  @override
  Future<ProfileEntity> getProfile() async {
    if (await _networkInfo.isConnected) {
      try {
        final profile = await _remoteDataSource.getProfile();
        // Custom serialization since model expects stats separately
        final jsonToSave = {
          'id': profile.id,
          'name': profile.name,
          'email': profile.email,
          'phone': profile.phone,
          'avatar': profile.avatarUrl,
          'created_at': profile.joinedAt.toIso8601String(),
          'stats': profile.stats,
        };
        await _cacheService.saveCache(_profileCacheKey, jsonToSave);
        return profile;
      } catch (e) {
        final cached = _getCachedProfile();
        if (cached != null) return cached;
        rethrow;
      }
    } else {
      final cached = _getCachedProfile();
      if (cached != null) return cached;
      throw Exception('Tidak ada koneksi internet dan tidak ada data cache.');
    }
  }

  @override
  Future<ProfileEntity> updateProfile(String name, String? email) async {
    if (await _networkInfo.isConnected) {
      final updatedProfile = await _remoteDataSource.updateProfile(name, email);
      // Update cache
      final cachedJson = _cacheService.getCache(_profileCacheKey) ?? {};
      cachedJson['name'] = updatedProfile.name;
      cachedJson['email'] = updatedProfile.email;
      await _cacheService.saveCache(_profileCacheKey, cachedJson);
      
      return updatedProfile;
    } else {
      throw Exception('Tidak ada koneksi internet untuk mengupdate profil.');
    }
  }

  @override
  Future<void> updateAvatar(String avatarId) async {
    if (await _networkInfo.isConnected) {
      await _remoteDataSource.updateAvatar(avatarId);
      // Update cache
      // Just a mock URL update for immediate UI reflection if possible, 
      // but usually we rely on refetching or returning the new URL.
      // We will just let the provider re-fetch the profile or set it manually.
    } else {
      throw Exception('Tidak ada koneksi internet untuk mengupdate avatar.');
    }
  }

  @override
  Future<void> changePassword(String oldPassword, String newPassword) async {
    if (await _networkInfo.isConnected) {
      await _remoteDataSource.changePassword(oldPassword, newPassword);
    } else {
      throw Exception('Tidak ada koneksi internet untuk mengganti kata sandi.');
    }
  }

  ProfileEntity? _getCachedProfile() {
    final cache = _cacheService.getCache(_profileCacheKey);
    if (cache != null && cache is Map<String, dynamic>) {
      final stats = cache['stats'] ?? {};
      return ProfileModel.fromJson(cache, stats);
    }
    return null;
  }
}
