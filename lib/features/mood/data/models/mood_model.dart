import '../../domain/entities/mood_entity.dart';

class MoodModel extends MoodEntity {
  const MoodModel({
    required super.id,
    required super.emoji,
    required super.label,
    super.notes,
    required super.sleepHours,
    required super.activities,
    required super.stressLevel,
    required super.date,
  });

  factory MoodModel.fromJson(Map<String, dynamic> json) {
    String moodStr = json['mood']?.toString() ?? '😐 Biasa';
    final parts = moodStr.split(' ');
    String emoji = parts.isNotEmpty ? parts.first : '😐';
    String label = parts.length > 1 ? parts.sublist(1).join(' ') : 'Biasa';

    return MoodModel(
      id: json['id']?.toString() ?? '',
      emoji: emoji,
      label: label,
      notes: json['note'],
      sleepHours: json['sleep_hours'] ?? 0,
      activities: (json['activity'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      stressLevel: json['stress_level'] ?? 5,
      date: json['created_at'] != null ? DateTime.parse(json['created_at']) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mood': '$emoji $label',
      'note': notes,
      'sleep_hours': sleepHours,
      'activity': activities,
      'stress_level': stressLevel,
    };
  }
}
