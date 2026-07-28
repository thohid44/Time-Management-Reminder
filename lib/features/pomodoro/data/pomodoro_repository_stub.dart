import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/pomodoro/models/pomodoro_model.dart';

class PomodoroRepository {
  PomodoroRepository(DatabaseService db);
  PomodoroSettings _settings = PomodoroSettings.defaults;

  Future<Result<List<PomodoroSession>>> getAllSessions() async =>
      const Success([]);

  Future<Result<PomodoroSession>> addSession(PomodoroSession session) async =>
      Success(session);

  Future<Result<PomodoroSettings>> loadSettings() async => Success(_settings);

  Future<Result<void>> saveSettings(PomodoroSettings settings) async {
    _settings = settings;
    return const Success(null);
  }
}
