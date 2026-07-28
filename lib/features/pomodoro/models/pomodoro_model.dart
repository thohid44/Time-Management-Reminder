enum PomodoroPhase { focus, shortBreak, longBreak }

class PomodoroSession {
  const PomodoroSession({
    required this.id,
    required this.completedAt,
    required this.focusMinutes,
  });

  final String id;
  final DateTime completedAt;
  final int focusMinutes;
}

class PomodoroSettings {
  const PomodoroSettings({
    required this.focusMinutes,
    required this.shortBreakMinutes,
    required this.completedFocusCount,
  });

  final int focusMinutes;
  final int shortBreakMinutes;
  final int completedFocusCount;

  static const defaults = PomodoroSettings(
    focusMinutes: PomodoroConstants.focusMinutes,
    shortBreakMinutes: PomodoroConstants.shortBreakMinutes,
    completedFocusCount: 0,
  );
}

abstract final class PomodoroConstants {
  static const int focusMinutes = 25;
  static const int shortBreakMinutes = 5;
  static const int longBreakMinutes = 15;
  static const int sessionsUntilLongBreak = 4;

  static String phaseLabel(PomodoroPhase phase) {
    switch (phase) {
      case PomodoroPhase.focus:
        return 'Focus';
      case PomodoroPhase.shortBreak:
        return 'Short Break';
      case PomodoroPhase.longBreak:
        return 'Long Break';
    }
  }

  static String phaseHint(PomodoroPhase phase) {
    switch (phase) {
      case PomodoroPhase.focus:
        return 'Stay focused on one task';
      case PomodoroPhase.shortBreak:
        return 'Take a short rest';
      case PomodoroPhase.longBreak:
        return 'Enjoy a longer break';
    }
  }

  static int durationSeconds(PomodoroPhase phase) {
    switch (phase) {
      case PomodoroPhase.focus:
        return focusMinutes * 60;
      case PomodoroPhase.shortBreak:
        return shortBreakMinutes * 60;
      case PomodoroPhase.longBreak:
        return longBreakMinutes * 60;
    }
  }
}
