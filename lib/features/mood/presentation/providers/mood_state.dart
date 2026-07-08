import '../../domain/entities/mood_entity.dart';

class MoodState {
  final List<MoodEntity> history;
  final bool isLoading;
  final String? error;
  final Map<String, dynamic>? statistics;

  const MoodState({
    this.history = const [],
    this.isLoading = false,
    this.error,
    this.statistics,
  });

  MoodState copyWith({
    List<MoodEntity>? history,
    bool? isLoading,
    String? error,
    Map<String, dynamic>? statistics,
  }) {
    return MoodState(
      history: history ?? this.history,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      statistics: statistics ?? this.statistics,
    );
  }
}
