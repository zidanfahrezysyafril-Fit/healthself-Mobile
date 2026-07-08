import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_shadow.dart';
import '../../../../core/network/network_info.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/profile_provider.dart';
import '../../../../core/theme/theme_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class NotificationStateNotifier extends Notifier<bool> {
  @override
  bool build() => true;

  void toggle() => state = !state;
  void setEnabled(bool val) => state = val;
}

final notificationStateProvider = NotifierProvider<NotificationStateNotifier, bool>(() {
  return NotificationStateNotifier();
});

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text('logout_confirm_title'.tr(), style: const TextStyle(fontWeight: FontWeight.bold)),
          content: Text('logout_confirm_message'.tr()),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.radiusLg,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text('cancel'.tr(), style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7))),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(dialogContext).pop();
                try {
                  await ref.read(authProvider.notifier).logout();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('logout_success'.tr())),
                    );
                    context.go('/login');
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${'logout_fail'.tr()} $e')),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: Text('logout'.tr(), style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  void _showEditProfileDialog(BuildContext context, WidgetRef ref, dynamic profile) {
    final nameController = TextEditingController(text: profile.name);
    final emailController = TextEditingController(text: profile.email);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('edit_profile'.tr()),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Nama Lengkap'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('cancel'.tr()),
            ),
            ElevatedButton(
              onPressed: () async {
                final navigator = Navigator.of(context);
                final scaffold = ScaffoldMessenger.of(context);
                
                try {
                  await ref.read(profileProvider.notifier).updateProfile(
                    nameController.text.trim(),
                    emailController.text.trim(),
                  );
                  navigator.pop();
                  scaffold.showSnackBar(SnackBar(content: Text('profile_updated'.tr())));
                } catch (e) {
                  scaffold.showSnackBar(SnackBar(content: Text(e.toString())));
                }
              },
              child: Text('save'.tr()),
            ),
          ],
        );
      },
    );
  }

  void _showChangePasswordDialog(BuildContext context, WidgetRef ref) {
    final currentController = TextEditingController();
    final newController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('change_password'.tr()),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: currentController,
                decoration: const InputDecoration(labelText: 'Password Saat Ini'),
                obscureText: true,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: newController,
                decoration: const InputDecoration(labelText: 'Password Baru'),
                obscureText: true,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('cancel'.tr()),
            ),
            ElevatedButton(
              onPressed: () async {
                final navigator = Navigator.of(context);
                final scaffold = ScaffoldMessenger.of(context);
                
                try {
                  await ref.read(profileProvider.notifier).changePassword(
                    currentController.text,
                    newController.text,
                  );
                  navigator.pop();
                  scaffold.showSnackBar(SnackBar(content: Text('password_changed'.tr())));
                } catch (e) {
                  scaffold.showSnackBar(SnackBar(content: Text(e.toString())));
                }
              },
              child: Text('save'.tr()),
            ),
          ],
        );
      },
    );
  }

  void _showAvatarOptionsDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('choose_avatar'.tr()),
          content: SizedBox(
            width: double.maxFinite,
            child: GridView.builder(
              shrinkWrap: true,
              itemCount: 15,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final avatarUrl = 'https://api.dicebear.com/7.x/micah/png?seed=Avatar$index&backgroundColor=e2e8f0';
                return GestureDetector(
                  onTap: () async {
                    final navigator = Navigator.of(context);
                    final scaffold = ScaffoldMessenger.of(context);
                    try {
                      await ref.read(profileProvider.notifier).updateAvatar(avatarUrl);
                      navigator.pop();
                      scaffold.showSnackBar(SnackBar(content: Text('avatar_changed'.tr())));
                    } catch (e) {
                      scaffold.showSnackBar(SnackBar(content: Text(e.toString())));
                    }
                  },
                  child: CircleAvatar(
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: NetworkImage(avatarUrl),
                  ),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('close'.tr()),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final state = ref.watch(profileProvider);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Image.asset('assets/images/logo.png', fit: BoxFit.contain),
        ),
        leadingWidth: 56,
        title: Text('title_profile'.tr()),
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
      ),
      body: state.isLoading && state.profile == null
          ? const Center(child: CircularProgressIndicator())
          : state.error != null && state.profile == null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 60, color: Colors.redAccent),
                      const SizedBox(height: 16),
                      Text('${'error_load_profile'.tr()}\n${state.error}', textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => ref.read(profileProvider.notifier).fetchProfile(),
                        child: Text('try_again'.tr()),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    final isConnected = await ref.read(networkInfoProvider).isConnected;
                    if (!isConnected && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('offline_mode'.tr()),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                    }
                    await ref.read(profileProvider.notifier).fetchProfile();
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        // Header Section
                        _buildHeaderSection(context, ref, theme, state.profile!),
                        const SizedBox(height: 32),
                        
                        // Statistics Card
                        _buildStatisticsCard(theme, state.profile!),
                        const SizedBox(height: 40),
                        
                        // Menus
                        _buildActionMenus(context, theme, ref, state.profile!),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget _buildHeaderSection(BuildContext context, WidgetRef ref, ThemeData theme, dynamic profile) {
    final dateStr = DateFormat('dd MMM yyyy').format(profile.joinedAt);

    return Column(
      children: [
        Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 3),
              ),
              child: ClipOval(
                child: Image.network(
                  profile.avatarUrl ?? 'https://ui-avatars.com/api/?name=${Uri.encodeComponent(profile.name)}&background=800000&color=fff&size=128',
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: Container(
                        width: 100,
                        height: 100,
                        color: Colors.white,
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 100,
                    height: 100,
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.person, color: Colors.grey, size: 50),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: () => _showAvatarOptionsDialog(context, ref),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.edit_rounded,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          profile.name,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          profile.email,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.secondary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'Bergabung sejak: $dateStr',
            style: theme.textTheme.labelSmall?.copyWith(
              color: AppColors.secondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatisticsCard(ThemeData theme, dynamic profile) {
    final stats = profile.stats;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: AppRadius.radiusXl,
        boxShadow: AppShadow.medium,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatColumn(theme, 'Mood Dicatat', '${stats['total_moods'] ?? 0}', Icons.mood_rounded, Colors.orange),
          Container(width: 1, height: 40, color: Colors.grey.shade300),
          _buildStatColumn(theme, 'Chat AI', '${stats['total_chats'] ?? 0}', Icons.chat_bubble_rounded, Colors.blue),
          Container(width: 1, height: 40, color: Colors.grey.shade300),
          _buildStatColumn(theme, 'Artikel', '${stats['total_articles_saved'] ?? 0}', Icons.menu_book_rounded, Colors.green),
        ],
      ),
    );
  }

  Widget _buildStatColumn(ThemeData theme, String label, String value, IconData icon, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final Map<String, String> languages = {
      'id': 'Indonesia',
      'en': 'English',
      'ar': 'العربية (Arabic)',
      'ja': '日本語 (Japanese)',
      'ko': '한국어 (Korean)',
      'es': 'Español (Spanish)',
      'fr': 'Français (French)',
      'zh': '中文 (Chinese)',
      'th': 'ไทย (Thai)',
      'ru': 'Русский (Russian)',
    };

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('language'.tr()),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: languages.length,
              itemBuilder: (context, index) {
                final locale = languages.keys.elementAt(index);
                final name = languages.values.elementAt(index);
                final isSelected = context.locale.languageCode == locale;
                
                return ListTile(
                  title: Text(name),
                  trailing: isSelected ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
                  onTap: () {
                    context.setLocale(Locale(locale));
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionMenus(BuildContext context, ThemeData theme, WidgetRef ref, dynamic profile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Akun
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 8),
          child: Text(
            'account'.tr(),
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: AppRadius.radiusLg,
            boxShadow: AppShadow.small,
          ),
          child: Column(
            children: [
              _buildMenuTile(context, 
                title: 'edit_profile'.tr(),
                icon: Icons.person_outline_rounded,
                onTap: () => _showEditProfileDialog(context, ref, profile),
              ),
              const Divider(height: 1, indent: 56),
              _buildMenuTile(context, 
                title: 'change_password'.tr(),
                icon: Icons.lock_outline_rounded,
                onTap: () => _showChangePasswordDialog(context, ref),
              ),
              const Divider(height: 1, indent: 56),
              _buildMenuTile(context, 
                title: 'emergency_contact'.tr(),
                icon: Icons.emergency_share_outlined,
                onTap: () async {
                  final Uri url = Uri.parse('https://wa.me/6289623362099');
                  if (!await launchUrl(url)) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('cant_open_whatsapp'.tr())),
                      );
                    }
                  }
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        
        // Pengaturan
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 8),
          child: Text(
            'settings'.tr(),
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: AppRadius.radiusLg,
            boxShadow: AppShadow.small,
          ),
          child: Column(
            children: [
              Consumer(
                builder: (context, ref, child) {
                  final isNotifEnabled = ref.watch(notificationStateProvider);
                  return _buildMenuTile(context, 
                    title: 'notifications'.tr(),
                    icon: Icons.notifications_none_rounded,
                    trailing: Switch(
                      value: isNotifEnabled, 
                      onChanged: (val) => ref.read(notificationStateProvider.notifier).setEnabled(val), 
                      activeThumbColor: AppColors.primary,
                    ),
                    onTap: () => ref.read(notificationStateProvider.notifier).toggle(),
                  );
                },
              ),
              const Divider(height: 1, indent: 56),
              Consumer(
                builder: (context, ref, child) {
                  final isDarkMode = ref.watch(themeProvider);
                  return _buildMenuTile(context, 
                    title: 'dark_mode'.tr(),
                    icon: Icons.dark_mode_outlined,
                    trailing: Switch(
                      value: isDarkMode, 
                      onChanged: (val) => ref.read(themeProvider.notifier).toggleTheme(), 
                      activeThumbColor: AppColors.primary,
                    ),
                    onTap: () => ref.read(themeProvider.notifier).toggleTheme(),
                  );
                },
              ),
              const Divider(height: 1, indent: 56),
              _buildMenuTile(context, 
                title: 'language'.tr(),
                icon: Icons.language_rounded,
                subtitle: context.locale.languageCode.toUpperCase(),
                onTap: () => _showLanguageDialog(context),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Lainnya
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 8),
          child: Text(
            'others'.tr(),
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: AppRadius.radiusLg,
            boxShadow: AppShadow.small,
          ),
          child: Column(
            children: [
              _buildMenuTile(context, 
                title: 'about_app'.tr(),
                icon: Icons.info_outline_rounded,
                onTap: () {
                  _showInfoDialog(context, 'about_app'.tr(), 'about_app_content');
                },
              ),
              const Divider(height: 1, indent: 56),
              _buildMenuTile(context, 
                title: 'privacy_policy'.tr(),
                icon: Icons.privacy_tip_outlined,
                onTap: () {
                  _showInfoDialog(context, 'privacy_policy'.tr(), 'privacy_policy_content');
                },
              ),
              const Divider(height: 1, indent: 56),
              _buildMenuTile(context, 
                title: 'terms'.tr(),
                icon: Icons.description_outlined,
                onTap: () {
                  _showInfoDialog(context, 'terms'.tr(), 'terms_content');
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),

        // Logout
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => _showLogoutDialog(context, ref),
            icon: const Icon(Icons.logout_rounded),
            label: Text('logout'.tr(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade50,
              foregroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(vertical: 16),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.radiusLg,
                side: BorderSide(color: Colors.red.shade200),
              ),
            ),
          ),
        ),
        const SizedBox(height: 120),
      ],
    );
  }

  Widget _buildMenuTile(
    BuildContext context, {
    required String title,
    required IconData icon,
    String? subtitle,
    Widget? trailing,
    Color? color,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon, color: color ?? theme.colorScheme.primary),
      title: Text(
        title,
        style: TextStyle(
          color: color ?? theme.colorScheme.onSurface,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: subtitle != null ? Text(subtitle, style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.6))) : null,
      trailing: trailing ?? Icon(Icons.chevron_right_rounded, color: theme.colorScheme.onSurface.withValues(alpha: 0.3)),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.radiusLg),
    );
  }

  void _showInfoDialog(BuildContext context, String title, String contentKey) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: Text(
              contentKey.tr(),
              style: const TextStyle(height: 1.5),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('close'.tr()),
            ),
          ],
        );
      },
    );
  }
}
