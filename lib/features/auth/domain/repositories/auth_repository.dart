import '../entities/authentication_entity.dart';

/// Abstract repository defining the authentication contract.
/// The implementation of this interface will reside in the data layer.
abstract class AuthRepository {
  /// Attempts to log in a user with the provided credentials.
  Future<AuthenticationEntity> login(String email, String password);

  /// Attempts to register a new user.
  Future<AuthenticationEntity> register(String name, String email, String password);

  /// Logs out the currently authenticated user.
  Future<void> logout();

  /// Sends a forgot password request for the given email.
  Future<void> forgotPassword(String email);
}
