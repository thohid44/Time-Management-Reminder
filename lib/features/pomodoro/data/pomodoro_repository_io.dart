import 'package:isar_community/isar.dart';
import 'package:note_alarm_app/core/database/collections/pomodoro_session_entity.dart';
import 'package:note_alarm_app/core/database/collections/pomodoro_settings_entity.dart';
import 'package:note_alarm_app/core/database/database_service_io.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/pomodoro/data/pomodoro_mapper.dart';
import 'package:note_alarm_app/features/pomodoro/models/pomodoro_model.dart';

class PomodoroRepository {
  PomodoroRepository(this._db);

  final DatabaseService _db;

  Future<Result<List<PomodoroSession>>> getAllSessions() async {
    try {
      if (!_db.isInitialized) return const Success([]);
      final entities = await _db.isar.pomodoroSessionEntitys
          .where()
          .sortByCompletedAtDesc()
          .findAll();
      return Success(entities.map(PomodoroMapper.toDomain).toList());
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to load pomodoro sessions', cause: e),
      );
    }
  }

  Future<Result<PomodoroSession>> addSession(PomodoroSession session) async {
    try {
      final entity = PomodoroMapper.toEntity(session);
      await _db.writeTxn(() async {
        await _db.isar.pomodoroSessionEntitys.put(entity);
      });
      return Success(session);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to save pomodoro session', cause: e),
      );
    }
  }

  Future<Result<PomodoroSettings>> loadSettings() async {
    try {
      if (!_db.isInitialized) return const Success(PomodoroSettings.defaults);
      final entity =
          await _db.isar.pomodoroSettingsEntitys.get(0) ??
              PomodoroSettingsEntity();
      return Success(
        PomodoroSettings(
          focusMinutes: entity.focusMinutes,
          shortBreakMinutes: entity.shortBreakMinutes,
          completedFocusCount: entity.completedFocusCount,
        ),
      );
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to load pomodoro settings', cause: e),
      );
    }
  }

  Future<Result<void>> saveSettings(PomodoroSettings settings) async {
    try {
      final entity = PomodoroSettingsEntity()
        ..id = 0
        ..focusMinutes = settings.focusMinutes
        ..shortBreakMinutes = settings.shortBreakMinutes
        ..completedFocusCount = settings.completedFocusCount;
      await _db.writeTxn(() async {
        await _db.isar.pomodoroSettingsEntitys.put(entity);
      });
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to save pomodoro settings', cause: e),
      );
    }
  }
}
