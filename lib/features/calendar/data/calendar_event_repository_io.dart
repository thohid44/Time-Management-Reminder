import 'package:isar_community/isar.dart';
import 'package:note_alarm_app/core/database/collections/calendar_event_entity.dart';
import 'package:note_alarm_app/core/database/database_service_io.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/calendar/data/calendar_event_mapper.dart';
import 'package:note_alarm_app/features/calendar/models/calendar_event_model.dart';

class CalendarEventRepository {
  CalendarEventRepository(this._db);

  final DatabaseService _db;

  Future<Result<List<CalendarEvent>>> getAll() async {
    try {
      if (!_db.isInitialized) return const Success([]);
      final entities = await _db.isar.calendarEventEntitys.where().findAll();
      entities.sort((a, b) {
        final aDt = DateTime(a.date.year, a.date.month, a.date.day, a.hour, a.minute);
        final bDt = DateTime(b.date.year, b.date.month, b.date.day, b.hour, b.minute);
        return aDt.compareTo(bDt);
      });
      return Success(entities.map(CalendarEventMapper.toDomain).toList());
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to load calendar events', cause: e),
      );
    }
  }

  Future<Result<CalendarEvent>> upsert(CalendarEvent event) async {
    try {
      final existing = await _db.isar.calendarEventEntitys
          .filter()
          .eventIdEqualTo(event.id)
          .findFirst();
      final toSave = event.copyWith(updatedAt: DateTime.now());
      final entity =
          CalendarEventMapper.toEntity(toSave, isarId: existing?.id);
      await _db.writeTxn(() async {
        await _db.isar.calendarEventEntitys.put(entity);
      });
      return Success(toSave);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to save calendar event', cause: e),
      );
    }
  }

  Future<Result<void>> delete(String id) async {
    try {
      final existing = await _db.isar.calendarEventEntitys
          .filter()
          .eventIdEqualTo(id)
          .findFirst();
      if (existing == null) return const Success(null);
      await _db.writeTxn(() async {
        await _db.isar.calendarEventEntitys.delete(existing.id);
      });
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to delete calendar event', cause: e),
      );
    }
  }
}
