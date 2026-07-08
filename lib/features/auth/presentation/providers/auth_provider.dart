import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_state.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/storage/token_manager.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return AuthRemoteDataSource(dio);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  final tokenManager = ref.watch(tokenManagerProvider);
  return AuthRepositoryImpl(
    remoteDataSource: remoteDataSource,
    tokenManager: tokenManager,
  );
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.watch(authRepositoryProvider));
});

final registerUseCaseProvider = Provider<RegisterUseCase>((ref) {
  return RegisterUseCase(ref.watch(authRepositoryProvider));
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  return LogoutUseCase(ref.watch(authRepositoryProvider));
});

final authProvider = NotifierProvider<AuthNotifier, AuthState>(() {
  return AuthNotifier();
});

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return const AuthInitial();
  }

  Future<void> login(String email, String password) async {
    state = const AuthLoading();
    try {
      final loginUseCase = ref.read(loginUseCaseProvider);
      final authEntity = await loginUseCase.execute(email, password);
      
      state = AuthAuthenticated(authEntity.user);
    } catch (e) {
      state = AuthError(e.toString());
    }
  }

  Future<void> register(String name, String email, String password) async {
    state = const AuthLoading();
    try {
      final registerUseCase = ref.read(registerUseCaseProvider);
      await registerUseCase.execute(name, email, password);
      state = const AuthRegistrationSuccess();
    } catch (e) {
      state = AuthError(e.toString());
    }
  }

  Future<void> logout() async {
    state = const AuthLoading();
    try {
      final logoutUseCase = ref.read(logoutUseCaseProvider);
      await logoutUseCase.execute();
    } catch (e) {
      // Ignore API errors during logout, we still want to clear local state
    } finally {
      // Clear cache on logout
      final cacheService = ref.read(localCacheServiceProvider);
      await cacheService.clearCache();
      
      state = const AuthUnauthenticated();
    }
  }
}
