import 'package:isar_community/isar.dart';
import 'package:note_alarm_app/core/database/collections/medicine_entity.dart';
import 'package:note_alarm_app/core/database/database_service_io.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/medicine/data/medicine_mapper.dart';
import 'package:note_alarm_app/features/medicine/models/medicine_model.dart';

class MedicineRepository {
  MedicineRepository(this._db);

  final DatabaseService _db;

  Future<Result<List<Medicine>>> getAll() async {
    try {
      if (!_db.isInitialized) return const Success([]);
      final entities = await _db.isar.medicineEntitys.where().findAll();
      return Success(entities.map(MedicineMapper.toDomain).toList());
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to load medicines', cause: e),
      );
    }
  }

  Future<Result<Medicine>> upsert(Medicine medicine) async {
    try {
      final existing = await _db.isar.medicineEntitys
          .filter()
          .medicineIdEqualTo(medicine.id)
          .findFirst();
      final entity = MedicineMapper.toEntity(medicine, isarId: existing?.id);
      await _db.writeTxn(() async {
        await _db.isar.medicineEntitys.put(entity);
      });
      return Success(medicine);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to save medicine', cause: e),
      );
    }
  }

  Future<Result<void>> delete(String id) async {
    try {
      final existing = await _db.isar.medicineEntitys
          .filter()
          .medicineIdEqualTo(id)
          .findFirst();
      if (existing == null) return const Success(null);
      await _db.writeTxn(() async {
        await _db.isar.medicineEntitys.delete(existing.id);
      });
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to delete medicine', cause: e),
      );
    }
  }
}
