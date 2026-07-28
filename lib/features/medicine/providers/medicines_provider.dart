import 'dart:async';

import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/services/notification_service.dart';
import 'package:note_alarm_app/features/medicine/data/medicine_repository.dart';
import 'package:note_alarm_app/features/medicine/models/medicine_model.dart';
import 'package:note_alarm_app/features/settings/data/settings_repository.dart';
import 'package:uuid/uuid.dart';

class MedicinesProvider extends ChangeNotifier {
  MedicinesProvider({
    List<Medicine>? initialMedicines,
    MedicineRepository? repository,
    NotificationService? notificationService,
    SettingsRepository? settingsRepository,
  })  : _repository = repository,
        _notificationService = notificationService,
        _settingsRepository = settingsRepository {
    if (initialMedicines != null) {
      _medicines.addAll(initialMedicines);
      if (notificationService != null) {
        unawaited(_rescheduleAll());
      }
    } else if (repository == null) {
      _medicines.addAll(_seedMedicines);
    }
  }

  static const _uuid = Uuid();

  final MedicineRepository? _repository;
  final NotificationService? _notificationService;
  final SettingsRepository? _settingsRepository;

  final List<Medicine> _medicines = [];
  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Future<void> load() async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.getAll();
    result.when(
      success: (items) {
        _medicines
          ..clear()
          ..addAll(items);
        notifyListeners();
        unawaited(_rescheduleAll());
      },
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  List<Medicine> get medicines => List.unmodifiable(_medicines);

  List<Medicine> get activeMedicines =>
      _medicines.where((m) => m.isActive).toList();

  int get totalCount => _medicines.length;

  int get activeCount => activeMedicines.length;

  Medicine? getById(String id) {
    try {
      return _medicines.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  List<Medicine> medicinesForSlot(MedicineTimeSlot slot) {
    return activeMedicines.where((m) => m.hasTimeSlot(slot)).toList()
      ..sort((a, b) => a.name.compareTo(b.name));
  }

  Map<MedicineTimeSlot, List<Medicine>> get groupedByTimeSlot {
    return {
      for (final slot in MedicineTimeSlot.values) slot: medicinesForSlot(slot),
    };
  }

  List<Medicine> get inactiveMedicines =>
      _medicines.where((m) => !m.isActive).toList();

  Medicine addMedicine(Medicine medicine) {
    _medicines.insert(0, medicine);
    notifyListeners();
    unawaited(_persistAndSchedule(medicine));
    return medicine;
  }

  Medicine createMedicine({
    required String name,
    required String dosage,
    required Set<MedicineTimeSlot> times,
    required MealTiming mealTiming,
    String? notes,
  }) {
    return addMedicine(
      Medicine(
        id: _uuid.v4(),
        name: name,
        dosage: dosage,
        times: times,
        mealTiming: mealTiming,
        notes: notes,
        createdAt: DateTime.now(),
      ),
    );
  }

  void updateMedicine(Medicine medicine) {
    final index = _medicines.indexWhere((m) => m.id == medicine.id);
    if (index == -1) return;
    _medicines[index] = medicine;
    notifyListeners();
    unawaited(_persistAndSchedule(medicine));
  }

  void toggleActive(String id) {
    final medicine = getById(id);
    if (medicine == null) return;
    updateMedicine(medicine.copyWith(isActive: !medicine.isActive));
  }

  void deleteMedicine(String id) {
    _medicines.removeWhere((m) => m.id == id);
    notifyListeners();
    unawaited(_deletePersisted(id));
  }

  Future<void> resyncNotifications() async {
    await _rescheduleAll();
  }

  Future<void> _persistAndSchedule(Medicine medicine) async {
    final repo = _repository;
    if (repo != null) {
      final result = await repo.upsert(medicine);
      result.when(
        success: (_) {},
        failure: (failure) {
          _errorMessage = failure.message;
          notifyListeners();
          debugPrint('Medicine persist failed: ${failure.message}');
        },
      );
    }
    await _syncNotification(medicine);
  }

  Future<void> _deletePersisted(String id) async {
    final repo = _repository;
    if (repo != null) {
      final result = await repo.delete(id);
      result.when(
        success: (_) {},
        failure: (failure) {
          _errorMessage = failure.message;
          notifyListeners();
        },
      );
    }
    await _notificationService?.cancelMedicine(id);
  }

  Future<void> _syncNotification(Medicine medicine) async {
    final notifications = _notificationService;
    if (notifications == null || !notifications.isInitialized) return;

    final settingsRepo = _settingsRepository;
    if (settingsRepo != null) {
      final settings = await settingsRepo.load();
      final enabled = settings.valueOrNull?.medicineEnabled ?? true;
      if (!enabled || !medicine.isActive) {
        await notifications.cancelMedicine(medicine.id);
        return;
      }
    } else if (!medicine.isActive) {
      await notifications.cancelMedicine(medicine.id);
      return;
    }

    await notifications.scheduleMedicine(medicine);
  }

  Future<void> _rescheduleAll() async {
    final notifications = _notificationService;
    if (notifications == null || !notifications.isInitialized) return;
    for (final medicine in _medicines) {
      await _syncNotification(medicine);
    }
  }

  static final List<Medicine> _seedMedicines = [
    Medicine(
      id: 'med-1',
      name: 'Vitamin D3',
      dosage: '1000 IU',
      times: {MedicineTimeSlot.morning},
      mealTiming: MealTiming.afterMeal,
      notes: 'Take with breakfast',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    ),
    Medicine(
      id: 'med-2',
      name: 'Metformin',
      dosage: '500 mg',
      times: {MedicineTimeSlot.morning, MedicineTimeSlot.night},
      mealTiming: MealTiming.withMeal,
      notes: 'Maintain blood sugar levels',
      createdAt: DateTime.now().subtract(const Duration(days: 14)),
    ),
    Medicine(
      id: 'med-3',
      name: 'Omega-3 Fish Oil',
      dosage: '1 capsule',
      times: {MedicineTimeSlot.afternoon},
      mealTiming: MealTiming.afterMeal,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    Medicine(
      id: 'med-4',
      name: 'Cetirizine',
      dosage: '10 mg',
      times: {MedicineTimeSlot.night},
      mealTiming: MealTiming.anytime,
      notes: 'For seasonal allergies',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    Medicine(
      id: 'med-5',
      name: 'Aspirin',
      dosage: '75 mg',
      times: {MedicineTimeSlot.morning},
      mealTiming: MealTiming.beforeMeal,
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
    ),
    Medicine(
      id: 'med-6',
      name: 'Calcium',
      dosage: '500 mg',
      times: {
        MedicineTimeSlot.morning,
        MedicineTimeSlot.afternoon,
        MedicineTimeSlot.night,
      },
      mealTiming: MealTiming.afterMeal,
      isActive: false,
      notes: 'Paused — waiting for refill',
      createdAt: DateTime.now().subtract(const Duration(days: 45)),
    ),
  ];
}
