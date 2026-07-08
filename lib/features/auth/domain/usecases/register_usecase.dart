import '../repositories/auth_repository.dart';
import '../entities/authentication_entity.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<AuthenticationEntity> execute(String name, String email, String password) async {
    return await repository.register(name, email, password);
  }
}
