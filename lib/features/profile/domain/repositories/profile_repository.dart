import '../entities/profile_entity.dart';

abstract class ProfileRepository {
  Future<ProfileEntity> getProfile();
  Future<ProfileEntity> updateProfile(String name, String? email);
  Future<void> updateAvatar(String avatarId);
  Future<void> changePassword(String currentPassword, String newPassword);
}
