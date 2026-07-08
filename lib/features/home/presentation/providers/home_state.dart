import '../../domain/entities/home_entities.dart';

sealed class HomeState {
  const HomeState();
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final DashboardEntity data;
  const HomeLoaded(this.data);
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
}

class HomeEmpty extends HomeState {
  final String message;
  const HomeEmpty(this.message);
}
