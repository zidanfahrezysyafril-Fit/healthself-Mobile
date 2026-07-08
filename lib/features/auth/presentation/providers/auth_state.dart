import '../../domain/entities/user_entity.dart';

/// Represents the various states of authentication in the application.
/// Used by Riverpod to reactively update the UI based on auth status.
sealed class AuthState {
  const AuthState();
}

/// Initial state when the app starts, before checking auth status.
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// Loading state during an authentication operation (e.g., logging in).
class AuthLoading extends AuthState {
  const AuthLoading();
}

/// State when a user is successfully authenticated.
class AuthAuthenticated extends AuthState {
  final UserEntity user;
  
  const AuthAuthenticated(this.user);
}

/// State when no user is authenticated (e.g., logged out, or auth failed).
class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

/// State when an error occurs during an authentication operation.
class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);
}

/// State when a user successfully registers but is not yet authenticated.
class AuthRegistrationSuccess extends AuthState {
  const AuthRegistrationSuccess();
}
