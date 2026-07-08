import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_shadow.dart';
import '../../domain/entities/home_entities.dart';
import '../providers/home_provider.dart';
import '../providers/home_state.dart';
import '../../../../core/network/network_info.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeProvider);

    return Scaffold(
      body: RefreshIndicator(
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
          await ref.read(homeProvider.notifier).refresh();
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverAppBar(
              floating: false,
              pinned: true,
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              surfaceTintColor: Colors.transparent,
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _getCurrentDate(),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  _buildAppBarTitle(context, homeState),
                ],
              ),
              leading: Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Image.asset('assets/images/logo.png', fit: BoxFit.contain),
              ),
              leadingWidth: 56,
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: _buildContent(context, ref, homeState),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCurrentDate() {
    final now = DateTime.now();
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];
    const days = ['Minggu', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu'];
    return '${days[now.weekday % 7]}, ${now.day} ${months[now.month - 1]} ${now.year}';
  }

  Widget _buildAppBarTitle(BuildContext context, HomeState state) {
    if (state is HomeLoading || state is HomeInitial) {
      return Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          width: 150,
          height: 24,
          color: Colors.white,
        ),
      );
    }
    
    String userName = 'Pengguna';
    if (state is HomeLoaded) {
      userName = state.data.user.name;
    }
    
    return Text(
      'Halo, $userName 👋',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref, HomeState state) {
    if (state is HomeError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 100),
          child: Column(
            children: [
              const Icon(Icons.error_outline, size: 60, color: Colors.redAccent),
              const SizedBox(height: 16),
              Text('${'error_load_data'.tr()}\n${state.message}', textAlign: TextAlign.center),
            ],
          ),
        ),
      );
    }

    final isLoading = state is HomeLoading || state is HomeInitial;
    final data = state is HomeLoaded ? state.data : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        isLoading ? _buildQuoteSkeleton() : _buildDailyQuote(context, data!.dailyQuote).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0, curve: Curves.easeOutQuad),
        const SizedBox(height: 24),
        isLoading ? _buildMoodSkeleton() : _buildMoodTracker(context, ref, data!.moodToday).animate().fadeIn(delay: 100.ms, duration: 500.ms).slideY(begin: 0.1, end: 0, curve: Curves.easeOutQuad),
        const SizedBox(height: 32),
        _buildQuickMenu(context).animate().fadeIn(delay: 200.ms, duration: 500.ms),
        const SizedBox(height: 32),
        isLoading ? _buildArticleSkeleton() : _buildLatestArticles(context, data!.latestArticles).animate().fadeIn(delay: 300.ms, duration: 500.ms).slideY(begin: 0.1, end: 0, curve: Curves.easeOutQuad),
        const SizedBox(height: 100), // Extended padding for floating bottom bar
      ],
    );
  }

  Widget _buildQuoteSkeleton() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppRadius.radiusLg,
        ),
      ),
    );
  }

  Widget _buildDailyQuote(BuildContext context, QuoteEntity quote) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: AppRadius.radiusXl,
        boxShadow: AppShadow.glow(AppColors.primary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.format_quote_rounded, color: Colors.white70, size: 32),
          const SizedBox(height: 8),
          Text(
            '"${quote.quote}"',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                  height: 1.5,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            '- ${quote.author}',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Colors.white70,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildMoodSkeleton() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppRadius.radiusLg,
        ),
      ),
    );
  }

  Widget _buildMoodTracker(BuildContext context, WidgetRef ref, MoodEntity? mood) {
    final randomQuoteState = ref.watch(randomQuoteProvider);
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: AppRadius.radiusLg,
        boxShadow: AppShadow.small,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'how_do_you_feel'.tr(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(onTap: () => ref.read(randomQuoteProvider.notifier).generateDailyQuote(), child: _moodIcon(context, '😔', 'mood_sad'.tr(), isSelected: mood?.label == 'Sedih')),
                const SizedBox(width: 16),
                GestureDetector(onTap: () => ref.read(randomQuoteProvider.notifier).generateDailyQuote(), child: _moodIcon(context, '😐', 'mood_normal'.tr(), isSelected: mood?.label == 'Biasa')),
                const SizedBox(width: 16),
                GestureDetector(onTap: () => ref.read(randomQuoteProvider.notifier).generateDailyQuote(), child: _moodIcon(context, '🙂', 'mood_calm'.tr(), isSelected: mood?.label == 'Tenang')),
                const SizedBox(width: 16),
                GestureDetector(onTap: () => ref.read(randomQuoteProvider.notifier).generateDailyQuote(), child: _moodIcon(context, '😄', 'mood_happy'.tr(), isSelected: mood?.label == 'Senang')),
                const SizedBox(width: 16),
                GestureDetector(onTap: () => ref.read(randomQuoteProvider.notifier).generateDailyQuote(), child: _moodIcon(context, '🤩', 'mood_great'.tr(), isSelected: mood?.label == 'Hebat')),
              ],
            ),
          ),
          if (randomQuoteState.isToday && randomQuoteState.quote != null) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.05),
                borderRadius: AppRadius.radiusMd,
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
              ),
              child: Column(
                children: [
                  const Icon(Icons.favorite_rounded, color: AppColors.primary, size: 24),
                  const SizedBox(height: 8),
                  Text(
                    randomQuoteState.quote!.tr(),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontStyle: FontStyle.italic,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }



  Widget _moodIcon(BuildContext context, String emoji, String label, {bool isSelected = false}) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : Colors.transparent,
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.grey.withValues(alpha: 0.2),
              width: 2,
            ),
          ),
          child: Text(emoji, style: const TextStyle(fontSize: 24)),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: isSelected ? AppColors.primary : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
        ),
      ],
    );
  }

  Widget _buildQuickMenu(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Eksplorasi',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: _menuItem(context, Icons.chat_bubble_rounded, 'AI Chat', AppColors.primary, onTap: () => context.go('/chat'))),
            const SizedBox(width: 12),
            Expanded(child: _menuItem(context, Icons.article_rounded, 'Artikel', AppColors.secondary, onTap: () => context.go('/artikel'))),
            const SizedBox(width: 12),
            Expanded(child: _menuItem(context, Icons.mood_rounded, 'Tracker', AppColors.accent, onTap: () => context.go('/mood'))),
            const SizedBox(width: 12),
            Expanded(child: _menuItem(context, Icons.person_rounded, 'Profile', const Color(0xFF8B5CF6), onTap: () => context.go('/profile'))),
          ],
        ),
      ],
    );
  }

  Widget _menuItem(BuildContext context, IconData icon, String label, Color color, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: AppRadius.radiusMd,
              ),
              child: Center(
                child: Icon(icon, color: color, size: 28),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildArticleSkeleton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(width: 150, height: 24, color: Colors.white),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 2,
            itemBuilder: (context, index) {
              return Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: 280,
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: AppRadius.radiusLg,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLatestArticles(BuildContext context, List<ArticleEntity> articles) {
    if (articles.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(24),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: AppRadius.radiusLg,
        ),
        child: Column(
          children: [
            Icon(Icons.article_outlined, size: 48, color: Colors.grey.shade400),
            const SizedBox(height: 12),
              Text(
                'Belum ada artikel terbaru.',
                style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7)),
              ),
          ],
        ),
      );
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Artikel Terbaru',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () => context.go('/artikel'),
              child: Text(
                'Lihat Semua',
                style: TextStyle(color: AppColors.primary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: articles.length,
            clipBehavior: Clip.none,
            itemBuilder: (context, index) {
              return _articleCard(context, articles[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _articleCard(BuildContext context, ArticleEntity article) {
    return GestureDetector(
      onTap: () {
        context.push('/article/${article.slug}', extra: article);
      },
      child: Container(
      width: 280,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: AppRadius.radiusLg,
        boxShadow: AppShadow.small,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Container(
              height: 120,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.network(
                  article.imageUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: Colors.grey.shade200,
                      child: Center(
                        child: CircularProgressIndicator(color: AppColors.primary),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: double.infinity,
                    height: 120,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.image_not_supported, color: Colors.grey, size: 40),
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.category,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  article.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    ));
  }
}
