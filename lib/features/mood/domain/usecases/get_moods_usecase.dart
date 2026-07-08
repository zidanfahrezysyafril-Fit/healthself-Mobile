import '../entities/mood_entity.dart';
import '../repositories/mood_repository.dart';

class GetMoodsUseCase {
  final MoodRepository _repository;

  GetMoodsUseCase(this._repository);

  Future<List<MoodEntity>> execute() {
    return _repository.getMoods();
  }
}
