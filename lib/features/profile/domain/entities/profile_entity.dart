class ProfileEntity {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? avatarUrl;
  final DateTime joinedAt;
  final Map<String, dynamic> stats;

  const ProfileEntity({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatarUrl,
    required this.joinedAt,
    this.stats = const {},
  });
}
