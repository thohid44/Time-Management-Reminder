import 'package:note_alarm_app/features/habit/models/habit_model.dart';
import 'package:note_alarm_app/features/journal/models/journal_model.dart';
import 'package:note_alarm_app/features/notes/models/note_model.dart';
import 'package:note_alarm_app/features/pomodoro/models/pomodoro_model.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';
import 'package:note_alarm_app/features/statistics/models/statistics_models.dart';
import 'package:note_alarm_app/features/todo/models/task_model.dart';

/// Builds weekly activity bars from live domain data (Mon–Sun).
abstract final class StatisticsAggregator {
  static const _labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  static List<WeeklyActivityPoint> weeklyActivity({
    required List<Note> notes,
    required List<Task> tasks,
    required List<Habit> habits,
    required List<JournalEntry> journals,
    required List<Reminder> reminders,
    required List<PomodoroSession> pomodoroSessions,
    DateTime? now,
  }) {
    final today = now ?? DateTime.now();
    final monday = DateTime(today.year, today.month, today.day)
        .subtract(Duration(days: today.weekday - 1));

    final values = List<double>.filled(7, 0);

    for (var i = 0; i < 7; i++) {
      final day = monday.add(Duration(days: i));

      final noteCount = notes
          .where(
            (n) =>
                !n.isTrashed &&
                _isSameDay(n.createdAt, day),
          )
          .length;

      final taskCount = tasks
          .where(
            (t) =>
                !t.isArchived &&
                t.isCompleted &&
                t.updatedAt != null &&
                _isSameDay(t.updatedAt!, day),
          )
          .length;

      final journalCount =
          journals.where((j) => _isSameDay(j.dateOnly, day)).length;

      final reminderCount = reminders
          .where(
            (r) =>
                !r.isArchived &&
                r.isCompleted &&
                r.updatedAt != null &&
                _isSameDay(r.updatedAt!, day),
          )
          .length;

      final pomodoroCount = pomodoroSessions
          .where((s) => _isSameDay(s.completedAt, day))
          .length;

      var habitScore = 0.0;
      for (final habit in habits) {
        if (habit.weeklyCompletion.length > i) {
          habitScore += habit.weeklyCompletion[i];
        }
      }

      // Weight activity types into a single bar height.
      values[i] = noteCount +
          taskCount * 1.5 +
          journalCount +
          reminderCount * 1.2 +
          pomodoroCount * 2.0 +
          habitScore * 3.0;
    }

    return [
      for (var i = 0; i < 7; i++)
        WeeklyActivityPoint(label: _labels[i], value: values[i]),
    ];
  }

  static bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
