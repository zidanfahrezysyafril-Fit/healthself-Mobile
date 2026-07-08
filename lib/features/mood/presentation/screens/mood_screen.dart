import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_shadow.dart';
import '../../../../core/network/network_info.dart';
import '../providers/mood_provider.dart';
import '../widgets/mood_history_card.dart';
import '../widgets/add_mood_bottom_sheet.dart';
import 'mood_statistics_screen.dart';
import 'package:easy_localization/easy_localization.dart';

class MoodScreen extends ConsumerWidget {
  const MoodScreen({super.key});

  void _showAddMoodSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddMoodBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(moodProvider);
    final theme = Theme.of(context);

    // Check if user has added mood today
    final today = DateTime.now();
    final hasMoodToday = state.history.any((mood) =>
        mood.date.year == today.year &&
        mood.date.month == today.month &&
        mood.date.day == today.day);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Image.asset('assets/images/logo.png', fit: BoxFit.contain),
        ),
        leadingWidth: 56,
        title: Text('mood_tracker'.tr()),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart_rounded, color: AppColors.primary),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const MoodStatisticsScreen(),
                ),
              );
            },
            tooltip: 'Statistik',
          ),
          const SizedBox(width: 8),
        ],
      ),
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
          await ref.read(moodProvider.notifier).fetchMoods();
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: _buildTodayCard(context, hasMoodToday, theme),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Text(
                  'mood_history'.tr(),
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            if (state.isLoading && state.history.isEmpty)
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildSkeletonCard(),
                  childCount: 3,
                ),
              )
            else if (state.error != null && state.history.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 60),
                  child: Column(
                    children: [
                      const Icon(Icons.error_outline, size: 60, color: Colors.redAccent),
                      const SizedBox(height: 16),
                      Text('${'error_load_mood'.tr()}\n${state.error}', textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => ref.read(moodProvider.notifier).fetchMoods(),
                        child: Text('try_again'.tr()),
                      ),
                    ],
                  ),
                ),
              )
            else if (state.history.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 60),
                  child: Column(
                    children: [
                      Icon(Icons.history_rounded, size: 80, color: Colors.grey.shade300),
                      const SizedBox(height: 16),
                      Text(
                        'no_mood_history'.tr(),
                        style: TextStyle(fontSize: 18, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7)),
                      ),
                    ],
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final mood = state.history[index];
                      return MoodHistoryCard(mood: mood)
                          .animate()
                          .fadeIn(delay: (100 * index).ms, duration: 400.ms)
                          .slideX(begin: 0.1, end: 0, curve: Curves.easeOutQuad);
                    },
                    childCount: state.history.length,
                  ),
                ),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 100.0),
        child: FloatingActionButton.extended(
          onPressed: () => _showAddMoodSheet(context),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add_rounded),
          label: Text(
            'tambah_mood'.tr(),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonCard() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, left: 24, right: 24),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          height: 140,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: AppRadius.radiusLg,
          ),
        ),
      ),
    );
  }

  Widget _buildTodayCard(BuildContext context, bool hasMoodToday, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: hasMoodToday ? theme.colorScheme.surface : AppColors.primary,
        borderRadius: AppRadius.radiusXl,
        boxShadow: AppShadow.medium,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            hasMoodToday ? 'mood_today_title'.tr() : 'how_feeling'.tr(),
            style: theme.textTheme.titleLarge?.copyWith(
              color: hasMoodToday ? Theme.of(context).colorScheme.onSurface : Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            hasMoodToday
                ? 'mood_today_message'.tr()
                : 'mood_today_prompt'.tr(),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: hasMoodToday ? Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7) : Colors.white70,
            ),
          ),
          if (!hasMoodToday) ...[
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => _showAddMoodSheet(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.radiusLg,
                ),
              ),
              child: Text(
                'tambah_mood'.tr(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
