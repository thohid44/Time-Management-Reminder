import 'package:note_alarm_app/core/database/collections/pomodoro_session_entity.dart';
import 'package:note_alarm_app/features/pomodoro/models/pomodoro_model.dart';

abstract final class PomodoroMapper {
  static PomodoroSession toDomain(PomodoroSessionEntity entity) {
    return PomodoroSession(
      id: entity.sessionId,
      completedAt: entity.completedAt,
      focusMinutes: entity.focusMinutes,
    );
  }

  static PomodoroSessionEntity toEntity(
    PomodoroSession session, {
    int? isarId,
  }) {
    final entity = PomodoroSessionEntity()
      ..sessionId = session.id
      ..completedAt = session.completedAt
      ..focusMinutes = session.focusMinutes;

    if (isarId != null) entity.id = isarId;
    return entity;
  }
}
