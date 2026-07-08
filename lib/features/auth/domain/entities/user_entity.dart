/// Represents a user within the domain layer.
/// This entity contains the core business data for a user
/// and is independent of any specific external data source (like JSON or API).
class UserEntity {
  final String id;
  final String name;
  final String email;
  final String? profilePicture;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.profilePicture,
  });
}
