import 'dart:async';

import 'package:flutter/material.dart';
import 'package:note_alarm_app/features/pomodoro/data/pomodoro_repository.dart';
import 'package:note_alarm_app/features/pomodoro/models/pomodoro_model.dart';
import 'package:uuid/uuid.dart';

class PomodoroProvider extends ChangeNotifier {
  PomodoroProvider({
    List<PomodoroSession>? initialSessions,
    PomodoroSettings? initialSettings,
    PomodoroRepository? repository,
  }) : _repository = repository {
    final settings = initialSettings ?? PomodoroSettings.defaults;
    _focusDuration = settings.focusMinutes * 60;
    _breakDuration = settings.shortBreakMinutes * 60;
    _completedFocusCount = settings.completedFocusCount;

    if (initialSessions != null) {
      _sessions.addAll(initialSessions);
    } else if (repository == null) {
      // No seed sessions for widget tests / in-memory mode.
    }

    _remainingSeconds = PomodoroConstants.durationSeconds(_currentPhase);
    if (_currentPhase == PomodoroPhase.focus) {
      _remainingSeconds = _focusDuration;
    }
  }

  static const _uuid = Uuid();

  final PomodoroRepository? _repository;

  Timer? _timer;

  int _focusDuration = PomodoroConstants.focusMinutes * 60;
  int _breakDuration = PomodoroConstants.shortBreakMinutes * 60;
  PomodoroPhase _currentPhase = PomodoroPhase.focus;
  int _remainingSeconds = 0;
  bool _isRunning = false;
  int _completedFocusCount = 0;
  final List<PomodoroSession> _sessions = [];

  int get focusDuration => _focusDuration;
  int get breakDuration => _breakDuration;
  PomodoroPhase get currentPhase => _currentPhase;
  int get remainingSeconds => _remainingSeconds;
  bool get isRunning => _isRunning;
  int get completedFocusCount => _completedFocusCount;

  List<PomodoroSession> get allSessions => List.unmodifiable(_sessions);

  List<PomodoroSession> get todaySessions {
    final now = DateTime.now();
    return _sessions
        .where(
          (s) =>
              s.completedAt.year == now.year &&
              s.completedAt.month == now.month &&
              s.completedAt.day == now.day,
        )
        .toList();
  }

  int get todaySessionCount => todaySessions.length;

  int get todayFocusMinutes =>
      todaySessions.fold(0, (sum, s) => sum + s.focusMinutes);

  int get currentPhaseDuration {
    switch (_currentPhase) {
      case PomodoroPhase.focus:
        return _focusDuration;
      case PomodoroPhase.shortBreak:
        return _breakDuration;
      case PomodoroPhase.longBreak:
        return PomodoroConstants.longBreakMinutes * 60;
    }
  }

  double get progress {
    final total = currentPhaseDuration;
    if (total <= 0) return 0;
    return 1 - (_remainingSeconds / total);
  }

  String get remainingLabel {
    final minutes = _remainingSeconds ~/ 60;
    final seconds = _remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  Future<void> load() async {
    final repo = _repository;
    if (repo == null) return;

    final sessionsResult = await repo.getAllSessions();
    sessionsResult.when(
      success: (items) {
        _sessions
          ..clear()
          ..addAll(items);
      },
      failure: (failure) {
        debugPrint('Pomodoro load sessions failed: ${failure.message}');
      },
    );

    final settingsResult = await repo.loadSettings();
    settingsResult.when(
      success: (settings) {
        _focusDuration = settings.focusMinutes * 60;
        _breakDuration = settings.shortBreakMinutes * 60;
        _completedFocusCount = settings.completedFocusCount;
        if (!_isRunning) {
          _remainingSeconds = currentPhaseDuration;
        }
      },
      failure: (failure) {
        debugPrint('Pomodoro load settings failed: ${failure.message}');
      },
    );
    notifyListeners();
  }

  void start() {
    if (_isRunning) return;
    _isRunning = true;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    notifyListeners();
  }

  void pause() {
    if (!_isRunning) return;
    _isRunning = false;
    _timer?.cancel();
    _timer = null;
    notifyListeners();
  }

  void reset() {
    pause();
    _remainingSeconds = currentPhaseDuration;
    notifyListeners();
  }

  void skipPhase() {
    pause();
    _completePhase();
  }

  void setFocusMinutes(int minutes) {
    if (_isRunning) return;
    _focusDuration = minutes * 60;
    if (_currentPhase == PomodoroPhase.focus) {
      _remainingSeconds = _focusDuration;
    }
    notifyListeners();
    unawaited(_persistSettings());
  }

  void setBreakMinutes(int minutes) {
    if (_isRunning) return;
    _breakDuration = minutes * 60;
    if (_currentPhase == PomodoroPhase.shortBreak) {
      _remainingSeconds = _breakDuration;
    }
    notifyListeners();
    unawaited(_persistSettings());
  }

  void _tick() {
    if (_remainingSeconds <= 1) {
      _remainingSeconds = 0;
      pause();
      _completePhase();
      return;
    }
    _remainingSeconds -= 1;
    notifyListeners();
  }

  void _completePhase() {
    if (_currentPhase == PomodoroPhase.focus) {
      _completedFocusCount += 1;
      final session = PomodoroSession(
        id: _uuid.v4(),
        completedAt: DateTime.now(),
        focusMinutes: _focusDuration ~/ 60,
      );
      _sessions.insert(0, session);
      unawaited(_persistSession(session));
      unawaited(_persistSettings());

      final needsLongBreak = _completedFocusCount %
              PomodoroConstants.sessionsUntilLongBreak ==
          0;
      _currentPhase =
          needsLongBreak ? PomodoroPhase.longBreak : PomodoroPhase.shortBreak;
    } else {
      _currentPhase = PomodoroPhase.focus;
    }

    _remainingSeconds = currentPhaseDuration;
    notifyListeners();
  }

  Future<void> _persistSession(PomodoroSession session) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.addSession(session);
    result.when(
      success: (_) {},
      failure: (failure) {
        debugPrint('Pomodoro session persist failed: ${failure.message}');
      },
    );
  }

  Future<void> _persistSettings() async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.saveSettings(
      PomodoroSettings(
        focusMinutes: _focusDuration ~/ 60,
        shortBreakMinutes: _breakDuration ~/ 60,
        completedFocusCount: _completedFocusCount,
      ),
    );
    result.when(
      success: (_) {},
      failure: (failure) {
        debugPrint('Pomodoro settings persist failed: ${failure.message}');
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
