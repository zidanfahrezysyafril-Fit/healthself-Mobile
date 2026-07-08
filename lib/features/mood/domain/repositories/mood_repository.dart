import '../entities/mood_entity.dart';

abstract class MoodRepository {
  Future<List<MoodEntity>> getMoods();
  Future<MoodEntity> addMood(MoodEntity mood);
  Future<Map<String, dynamic>> getStatistics();
}
