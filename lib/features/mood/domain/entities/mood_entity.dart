class MoodEntity {
  final String id;
  final String emoji;
  final String label;
  final String? notes;
  final int sleepHours;
  final List<String> activities;
  final int stressLevel;
  final DateTime date;

  const MoodEntity({
    required this.id,
    required this.emoji,
    required this.label,
    this.notes,
    required this.sleepHours,
    required this.activities,
    required this.stressLevel,
    required this.date,
  });
}
