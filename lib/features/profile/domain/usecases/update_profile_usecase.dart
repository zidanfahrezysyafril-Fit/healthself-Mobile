import '../entities/profile_entity.dart';
import '../repositories/profile_repository.dart';

class UpdateProfileUseCase {
  final ProfileRepository _repository;

  UpdateProfileUseCase(this._repository);

  Future<ProfileEntity> execute(String name, String? email) {
    return _repository.updateProfile(name, email);
  }
}
