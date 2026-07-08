import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/mood_remote_datasource.dart';
import '../../data/repositories/mood_repository_impl.dart';
import '../../domain/entities/mood_entity.dart';
import '../../domain/usecases/add_mood_usecase.dart';
import '../../domain/usecases/get_mood_statistics_usecase.dart';
import '../../domain/usecases/get_moods_usecase.dart';
import 'mood_state.dart';

import '../../../../core/network/network_info.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../../../home/presentation/providers/home_provider.dart';
import '../../../profile/presentation/providers/profile_provider.dart';

final moodRemoteDataSourceProvider = Provider((ref) {
  return MoodRemoteDataSource(ref.watch(dioProvider));
});

final moodRepositoryProvider = Provider((ref) {
  return MoodRepositoryImpl(
    ref.watch(moodRemoteDataSourceProvider),
    ref.watch(networkInfoProvider),
    ref.watch(localCacheServiceProvider),
  );
});

final getMoodsUseCaseProvider = Provider((ref) {
  return GetMoodsUseCase(ref.watch(moodRepositoryProvider));
});

final addMoodUseCaseProvider = Provider((ref) {
  return AddMoodUseCase(ref.watch(moodRepositoryProvider));
});

final getMoodStatisticsUseCaseProvider = Provider((ref) {
  return GetMoodStatisticsUseCase(ref.watch(moodRepositoryProvider));
});

final moodProvider = NotifierProvider<MoodNotifier, MoodState>(() {
  return MoodNotifier();
});

class MoodNotifier extends Notifier<MoodState> {
  @override
  MoodState build() {
    // Initial fetch
    Future.microtask(() => fetchMoods());
    return const MoodState(isLoading: true);
  }

  Future<void> fetchMoods() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final usecase = ref.read(getMoodsUseCaseProvider);
      final moods = await usecase.execute();
      state = state.copyWith(history: moods, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Type: ${e.runtimeType}, Msg: ${e.toString()}');
    }
  }

  Future<void> fetchStatistics() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final usecase = ref.read(getMoodStatisticsUseCaseProvider);
      final stats = await usecase.execute();
      state = state.copyWith(statistics: stats, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addMood(MoodEntity mood) async {
    // Optimistic UI update
    final oldHistory = state.history;
    state = state.copyWith(history: [mood, ...oldHistory]);

    try {
      final usecase = ref.read(addMoodUseCaseProvider);
      final newMood = await usecase.execute(mood);
      // Replace optimistic entry with the one from server
      state = state.copyWith(
        history: [newMood, ...oldHistory],
      );
      
      // Refresh Dashboard and Profile after successfully adding mood
      ref.read(homeProvider.notifier).refresh();
      ref.read(profileProvider.notifier).fetchProfile();
      
    } catch (e) {
      // Revert if failed
      state = state.copyWith(history: oldHistory, error: e.toString());
      rethrow; // So UI can show error
    }
  }
}
