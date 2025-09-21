

class MoodEntry {
  final double mood;
  final String? journal;
  final DateTime timestamp;
  final String? stressLevel;

  MoodEntry({
    required this.mood,
    this.journal,
    required this.timestamp,
    this.stressLevel,
  });
}
