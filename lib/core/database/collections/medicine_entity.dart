import 'package:isar_community/isar.dart';

part 'medicine_entity.g.dart';

@collection
class MedicineEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String medicineId;

  @Index(caseSensitive: false)
  late String name;

  late String dosage;

  /// MedicineTimeSlot names: morning | afternoon | night
  late List<String> times;

  /// MealTiming name: beforeMeal | afterMeal | withMeal | anytime
  late String mealTiming;

  late bool isActive;

  String? notes;

  late DateTime createdAt;
}
