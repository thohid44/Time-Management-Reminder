import 'package:isar_community/isar.dart';

part 'pomodoro_settings_entity.g.dart';

/// Singleton row (id = 0) for Pomodoro duration prefs and focus cycle count.
@collection
class PomodoroSettingsEntity {
  Id id = 0;

  int focusMinutes = 25;

  int shortBreakMinutes = 5;

  /// Lifetime focus completions used for long-break cadence.
  int completedFocusCount = 0;
}
