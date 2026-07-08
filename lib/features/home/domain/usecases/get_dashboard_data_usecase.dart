import '../entities/home_entities.dart';
import '../repositories/home_repository.dart';

class GetDashboardDataUseCase {
  final HomeRepository homeRepository;

  GetDashboardDataUseCase(this.homeRepository);

  Future<DashboardEntity> execute({bool forceRefresh = false}) async {
    return await homeRepository.getDashboardData(forceRefresh: forceRefresh);
  }
}
