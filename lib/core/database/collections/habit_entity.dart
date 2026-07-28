import 'package:isar_community/isar.dart';

part 'habit_entity.g.dart';

@collection
class HabitEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String habitId;

  @Index(caseSensitive: false)
  late String name;

  late int iconCodePoint;

  late int colorValue;

  late int todayCount;

  late int weeklyStreak;

  late int bestStreak;

  late double monthlyProgress;

  late int targetPerDay;

  late List<double> weeklyCompletion;

  /// HabitFrequency name: daily | weekly | monthly
  late String frequency;

  late DateTime createdAt;

  late DateTime updatedAt;

  /// Date-only used to reset todayCount across midnight.
  DateTime? lastTrackedDate;
}
