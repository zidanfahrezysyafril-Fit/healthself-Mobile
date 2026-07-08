import '../repositories/profile_repository.dart';

class ChangePasswordUseCase {
  final ProfileRepository _repository;

  ChangePasswordUseCase(this._repository);

  Future<void> execute(String oldPassword, String newPassword) {
    return _repository.changePassword(oldPassword, newPassword);
  }
}
