import '../entities/mood_entity.dart';
import '../repositories/mood_repository.dart';

class AddMoodUseCase {
  final MoodRepository _repository;

  AddMoodUseCase(this._repository);

  Future<MoodEntity> execute(MoodEntity mood) {
    return _repository.addMood(mood);
  }
}
