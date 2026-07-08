import '../repositories/auth_repository.dart';
import '../entities/authentication_entity.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<AuthenticationEntity> execute(String email, String password) async {
    return await repository.login(email, password);
  }
}
