import '../repositories/profile_repository.dart';

class UpdateAvatarUseCase {
  final ProfileRepository _repository;

  UpdateAvatarUseCase(this._repository);

  Future<void> execute(String avatarId) {
    return _repository.updateAvatar(avatarId);
  }
}
