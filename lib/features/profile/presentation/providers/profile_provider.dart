import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/profile_remote_datasource.dart';
import '../../data/models/profile_model.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../domain/usecases/change_password_usecase.dart';
import '../../domain/usecases/get_profile_usecase.dart';
import '../../domain/usecases/update_profile_usecase.dart';
import '../../domain/usecases/update_avatar_usecase.dart';
import 'profile_state.dart';

import '../../../../core/network/network_info.dart';
import '../../../../core/storage/local_cache_service.dart';

final profileRemoteDataSourceProvider = Provider((ref) {
  return ProfileRemoteDataSource(ref.watch(dioProvider));
});

final profileRepositoryProvider = Provider((ref) {
  return ProfileRepositoryImpl(
    ref.watch(profileRemoteDataSourceProvider),
    ref.watch(networkInfoProvider),
    ref.watch(localCacheServiceProvider),
  );
});

final getProfileUseCaseProvider = Provider((ref) {
  return GetProfileUseCase(ref.watch(profileRepositoryProvider));
});

final updateProfileUseCaseProvider = Provider((ref) {
  return UpdateProfileUseCase(ref.watch(profileRepositoryProvider));
});

final updateAvatarUseCaseProvider = Provider((ref) {
  return UpdateAvatarUseCase(ref.watch(profileRepositoryProvider));
});

final changePasswordUseCaseProvider = Provider((ref) {
  return ChangePasswordUseCase(ref.watch(profileRepositoryProvider));
});

final profileProvider = NotifierProvider<ProfileNotifier, ProfileState>(() {
  return ProfileNotifier();
});

class ProfileNotifier extends Notifier<ProfileState> {
  @override
  ProfileState build() {
    Future.microtask(() => fetchProfile());
    return const ProfileState(isLoading: true);
  }

  Future<void> fetchProfile() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final usecase = ref.read(getProfileUseCaseProvider);
      final profile = await usecase.execute();
      state = state.copyWith(profile: profile, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updateProfile(String name, String? email) async {
    // Keep old stats
    final oldStats = state.profile?.stats ?? {};
    
    state = state.copyWith(isLoading: true, error: null);
    try {
      final usecase = ref.read(updateProfileUseCaseProvider);
      final updatedProfile = await usecase.execute(name, email);
      
      // Inject old stats back into the new profile object since API doesn't return it on PUT
      final newProfileWithStats = ProfileModel(
        id: updatedProfile.id,
        name: updatedProfile.name,
        email: updatedProfile.email,
        phone: updatedProfile.phone,
        avatarUrl: updatedProfile.avatarUrl,
        joinedAt: updatedProfile.joinedAt,
        stats: oldStats,
      );

      state = state.copyWith(profile: newProfileWithStats, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      rethrow;
    }
  }

  Future<void> updateAvatar(String avatarId) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final usecase = ref.read(updateAvatarUseCaseProvider);
      await usecase.execute(avatarId);
      // Re-fetch profile to get updated avatar URL from server
      await fetchProfile();
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      rethrow;
    }
  }

  Future<void> changePassword(String oldPassword, String newPassword) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final usecase = ref.read(changePasswordUseCaseProvider);
      await usecase.execute(oldPassword, newPassword);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      rethrow;
    }
  }
}
