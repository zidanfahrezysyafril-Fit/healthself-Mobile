import 'user_entity.dart';

/// Represents the authentication state of a user in the domain layer.
/// Contains the access token and the authenticated user's information.
class AuthenticationEntity {
  final String accessToken;
  final UserEntity user;

  const AuthenticationEntity({
    required this.accessToken,
    required this.user,
  });
}
