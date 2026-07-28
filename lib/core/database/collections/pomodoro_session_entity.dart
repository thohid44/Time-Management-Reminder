import 'package:isar_community/isar.dart';

part 'pomodoro_session_entity.g.dart';

@collection
class PomodoroSessionEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String sessionId;

  @Index()
  late DateTime completedAt;

  late int focusMinutes;
}
