import '../repositories/mood_repository.dart';

class GetMoodStatisticsUseCase {
  final MoodRepository _repository;

  GetMoodStatisticsUseCase(this._repository);

  Future<Map<String, dynamic>> execute() {
    return _repository.getStatistics();
  }
}
