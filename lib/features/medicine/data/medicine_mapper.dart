import 'package:note_alarm_app/core/database/collections/medicine_entity.dart';
import 'package:note_alarm_app/features/medicine/models/medicine_model.dart';

abstract final class MedicineMapper {
  static Medicine toDomain(MedicineEntity entity) {
    final times = entity.times
        .map(
          (name) => MedicineTimeSlot.values.firstWhere(
            (e) => e.name == name,
            orElse: () => MedicineTimeSlot.morning,
          ),
        )
        .toSet();

    return Medicine(
      id: entity.medicineId,
      name: entity.name,
      dosage: entity.dosage,
      times: times,
      mealTiming: MealTiming.values.firstWhere(
        (e) => e.name == entity.mealTiming,
        orElse: () => MealTiming.anytime,
      ),
      isActive: entity.isActive,
      notes: entity.notes,
      createdAt: entity.createdAt,
    );
  }

  static MedicineEntity toEntity(Medicine medicine, {int? isarId}) {
    final entity = MedicineEntity()
      ..medicineId = medicine.id
      ..name = medicine.name
      ..dosage = medicine.dosage
      ..times = medicine.times.map((t) => t.name).toList()
      ..mealTiming = medicine.mealTiming.name
      ..isActive = medicine.isActive
      ..notes = medicine.notes
      ..createdAt = medicine.createdAt;

    if (isarId != null) entity.id = isarId;
    return entity;
  }
}
