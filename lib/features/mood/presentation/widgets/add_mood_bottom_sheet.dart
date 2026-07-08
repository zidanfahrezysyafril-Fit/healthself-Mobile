import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../domain/entities/mood_entity.dart';
import '../providers/mood_provider.dart';

class AddMoodBottomSheet extends ConsumerStatefulWidget {
  const AddMoodBottomSheet({super.key});

  @override
  ConsumerState<AddMoodBottomSheet> createState() => _AddMoodBottomSheetState();
}

class _AddMoodBottomSheetState extends ConsumerState<AddMoodBottomSheet> {
  String? _selectedEmoji;
  String? _selectedLabelKey;
  double _stressLevel = 5;
  int _sleepHours = 7;
  final Set<String> _selectedActivityKeys = {};
  final TextEditingController _notesController = TextEditingController();

  final List<Map<String, String>> _moods = [
    {'emoji': '😀', 'key': 'mood_very_good'},
    {'emoji': '😊', 'key': 'mood_good'},
    {'emoji': '😐', 'key': 'mood_neutral'},
    {'emoji': '😔', 'key': 'mood_bad'},
    {'emoji': '😭', 'key': 'mood_very_bad'},
  ];

  final List<Map<String, dynamic>> _activities = [
    {'key': 'activity_work', 'icon': Icons.work_outline},
    {'key': 'activity_exercise', 'icon': Icons.fitness_center},
    {'key': 'activity_relax', 'icon': Icons.self_improvement},
    {'key': 'activity_family', 'icon': Icons.family_restroom},
    {'key': 'activity_friends', 'icon': Icons.people_outline},
    {'key': 'activity_study', 'icon': Icons.menu_book_rounded},
    {'key': 'activity_read', 'icon': Icons.auto_stories},
    {'key': 'activity_play', 'icon': Icons.sports_esports},
  ];

  void _saveMood() {
    if (_selectedEmoji == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('choose_mood'.tr())),
      );
      return;
    }

    final newMood = MoodEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      emoji: _selectedEmoji!,
      label: _selectedLabelKey!.tr(),
      notes: _notesController.text.trim(),
      sleepHours: _sleepHours,
      activities: _selectedActivityKeys.map((k) => k.tr()).toList(),
      stressLevel: _stressLevel.toInt(),
      date: DateTime.now(),
    );

    ref.read(moodProvider.notifier).addMood(newMood);
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Title
            Center(
              child: Text(
                'how_feeling'.tr(),
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Emoji picker
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _moods.map((mood) {
                final isSelected = _selectedEmoji == mood['emoji'];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedEmoji = mood['emoji'];
                      _selectedLabelKey = mood['key'];
                    });
                  },
                  child: AnimatedScale(
                    scale: isSelected ? 1.25 : 1.0,
                    duration: const Duration(milliseconds: 200),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary.withValues(alpha: 0.15)
                            : Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : Colors.transparent,
                          width: 2.5,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: AppColors.primary.withValues(alpha: 0.3),
                                  blurRadius: 12,
                                  spreadRadius: 2,
                                )
                              ]
                            : [],
                      ),
                      child: Text(
                        mood['emoji']!,
                        style: const TextStyle(fontSize: 32),
                      ),
                    ),
                  ),
                );
              }).toList(),
              ),
            ),
            if (_selectedLabelKey != null) ...[
              const SizedBox(height: 8),
              Center(
                child: Text(
                  _selectedLabelKey!.tr(),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 28),

            // Stress Level
            Text(
              'stress_level'.tr(),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.sentiment_very_satisfied, color: Colors.green, size: 22),
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 6,
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                    ),
                    child: Slider(
                      value: _stressLevel,
                      min: 1,
                      max: 10,
                      divisions: 9,
                      label: _stressLevel.round().toString(),
                      activeColor: _stressLevel > 7
                          ? Colors.red
                          : _stressLevel > 4
                              ? Colors.orange
                              : Colors.green,
                      onChanged: (value) {
                        setState(() {
                          _stressLevel = value;
                        });
                      },
                    ),
                  ),
                ),
                const Icon(Icons.sentiment_very_dissatisfied, color: Colors.red, size: 22),
              ],
            ),
            const SizedBox(height: 20),

            // Sleep Hours
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'sleep_hours'.tr(),
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          if (_sleepHours > 0) setState(() => _sleepHours--);
                        },
                        icon: const Icon(Icons.remove_rounded, size: 20),
                        color: AppColors.primary,
                        constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                        padding: EdgeInsets.zero,
                      ),
                      Text(
                        '$_sleepHours ${'hours'.tr()}',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          if (_sleepHours < 24) setState(() => _sleepHours++);
                        },
                        icon: const Icon(Icons.add_rounded, size: 20),
                        color: AppColors.primary,
                        constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Activities
            Text(
              'activities_today'.tr(),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _activities.map((act) {
                final key = act['key'] as String;
                final icon = act['icon'] as IconData;
                final isSelected = _selectedActivityKeys.contains(key);
                return FilterChip(
                  avatar: Icon(icon, size: 16, color: isSelected ? AppColors.primary : theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                  label: Text(key.tr()),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedActivityKeys.add(key);
                      } else {
                        _selectedActivityKeys.remove(key);
                      }
                    });
                  },
                  selectedColor: AppColors.primary.withValues(alpha: 0.15),
                  checkmarkColor: AppColors.primary,
                  backgroundColor: theme.colorScheme.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: AppRadius.radiusMd,
                    side: BorderSide(
                      color: isSelected ? AppColors.primary : theme.colorScheme.outlineVariant,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Notes
            Text(
              'additional_notes'.tr(),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _notesController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'notes_hint'.tr(),
                filled: true,
                fillColor: theme.colorScheme.surface,
                border: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMd,
                  borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMd,
                  borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: AppRadius.radiusMd,
                  borderSide: const BorderSide(color: AppColors.primary, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 28),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _saveMood,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shadowColor: AppColors.primary.withValues(alpha: 0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: AppRadius.radiusLg,
                  ),
                ),
                child: Text(
                  'save_mood'.tr(),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
