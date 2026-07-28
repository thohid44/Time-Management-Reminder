import 'package:isar_community/isar.dart';
import 'package:note_alarm_app/core/database/collections/alarm_entity.dart';
import 'package:note_alarm_app/core/database/database_service_io.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/alarm/data/alarm_mapper.dart';
import 'package:note_alarm_app/features/alarm/models/alarm_model.dart';

/// Offline-first Alarm persistence. UI must never access Isar directly.
class AlarmRepository {
  AlarmRepository(this._db);

  final DatabaseService _db;

  Future<Result<List<Alarm>>> getAll() async {
    try {
      if (!_db.isInitialized) {
        return const Success([]);
      }

      final entities = await _db.isar.alarmEntitys.where().findAll();
      entities.sort((a, b) {
        final aMin = a.hour * 60 + a.minute;
        final bMin = b.hour * 60 + b.minute;
        return aMin.compareTo(bMin);
      });
      return Success(entities.map(AlarmMapper.toDomain).toList());
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to load alarms', cause: e),
      );
    }
  }

  Future<Result<Alarm?>> getById(String id) async {
    try {
      final entity = await _db.isar.alarmEntitys
          .filter()
          .alarmIdEqualTo(id)
          .findFirst();
      if (entity == null) return const Success(null);
      return Success(AlarmMapper.toDomain(entity));
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to get alarm', cause: e),
      );
    }
  }

  Future<Result<Alarm>> upsert(Alarm alarm) async {
    try {
      final existing = await _db.isar.alarmEntitys
          .filter()
          .alarmIdEqualTo(alarm.id)
          .findFirst();

      final toSave = alarm.copyWith(updatedAt: DateTime.now());
      final entity = AlarmMapper.toEntity(toSave, isarId: existing?.id);

      await _db.writeTxn(() async {
        await _db.isar.alarmEntitys.put(entity);
      });

      return Success(toSave);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to save alarm', cause: e),
      );
    }
  }

  Future<Result<void>> delete(String id) async {
    try {
      final existing = await _db.isar.alarmEntitys
          .filter()
          .alarmIdEqualTo(id)
          .findFirst();
      if (existing == null) return const Success(null);

      await _db.writeTxn(() async {
        await _db.isar.alarmEntitys.delete(existing.id);
      });
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to delete alarm', cause: e),
      );
    }
  }
}
