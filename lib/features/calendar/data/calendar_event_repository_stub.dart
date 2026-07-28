import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/calendar/models/calendar_event_model.dart';

class CalendarEventRepository {
  CalendarEventRepository(DatabaseService db);

  Future<Result<List<CalendarEvent>>> getAll() async => const Success([]);

  Future<Result<CalendarEvent>> upsert(CalendarEvent event) async =>
      Success(event);

  Future<Result<void>> delete(String id) async => const Success(null);
}
