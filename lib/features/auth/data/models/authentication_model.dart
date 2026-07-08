import '../../domain/entities/authentication_entity.dart';
import 'user_model.dart';

/// Data Transfer Object (DTO) for [AuthenticationEntity].
/// Handles the mapping of authentication API responses.
class AuthenticationModel extends AuthenticationEntity {
  const AuthenticationModel({
    required super.accessToken,
    required UserModel super.user,
  });

  /// Creates an [AuthenticationModel] from a JSON map.
  factory AuthenticationModel.fromJson(Map<String, dynamic> json) {
    return AuthenticationModel(
      accessToken: json['access_token'] ?? '',
      user: UserModel.fromJson(json['user'] ?? {}),
    );
  }

  /// Converts the [AuthenticationModel] to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'user': (user as UserModel).toJson(),
    };
  }
}
