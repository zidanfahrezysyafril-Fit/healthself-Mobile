import '../../domain/entities/profile_entity.dart';

class ProfileModel extends ProfileEntity {
  const ProfileModel({
    required super.id,
    required super.name,
    required super.email,
    super.phone,
    super.avatarUrl,
    required super.joinedAt,
    super.stats,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json, Map<String, dynamic> stats) {
    return ProfileModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      avatarUrl: json['avatar'],
      joinedAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : DateTime.now(),
      stats: stats,
    );
  }
}
