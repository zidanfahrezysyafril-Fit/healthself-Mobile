import '../../../../core/storage/token_manager.dart';
import '../../domain/entities/authentication_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final TokenManager tokenManager;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenManager,
  });

  @override
  Future<AuthenticationEntity> login(String email, String password) async {
    final authModel = await remoteDataSource.login(email, password);
    await tokenManager.saveTokens(accessToken: authModel.accessToken);
    return authModel;
  }

  @override
  Future<AuthenticationEntity> register(String name, String email, String password) async {
    final authModel = await remoteDataSource.register(name, email, password);
    await tokenManager.saveTokens(accessToken: authModel.accessToken);
    return authModel;
  }

  @override
  Future<void> logout() async {
    try {
      await remoteDataSource.logout();
    } finally {
      await tokenManager.deleteTokens();
    }
  }

  @override
  Future<void> forgotPassword(String email) async {
    await Future.delayed(const Duration(seconds: 1));
  }
}
