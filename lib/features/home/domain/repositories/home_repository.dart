import '../entities/home_entities.dart';

abstract class HomeRepository {
  Future<DashboardEntity> getDashboardData({bool forceRefresh = false});
}
