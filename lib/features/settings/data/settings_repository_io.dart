import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/database/collections/app_settings_entity.dart';
import 'package:note_alarm_app/core/database/database_service_io.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/settings/models/app_settings_model.dart';

/// Persists app settings in Isar. UI never accesses the database directly.
class SettingsRepository {
  SettingsRepository(this._db);

  final DatabaseService _db;

  static const int _settingsId = 0;

  Future<Result<AppSettings>> load() async {
    try {
      if (!_db.isInitialized) {
        return const Success(AppSettings.defaults);
      }

      final entity = await _db.isar.appSettingsEntitys.get(_settingsId);
      if (entity == null) {
        final created = await _persist(AppSettings.defaults);
        return created;
      }
      return Success(_mapEntity(entity));
    } catch (e) {
      return Failure(
        DatabaseFailure(
          message: 'Failed to load settings',
          cause: e,
        ),
      );
    }
  }

  Future<Result<void>> save(AppSettings settings) async {
    final result = await _persist(settings);
    return result.map((_) {});
  }

  /// Updates theme only, preserving other persisted settings.
  Future<Result<void>> saveThemeMode(ThemeMode mode) async {
    final loaded = await load();
    return loaded.when(
      success: (current) => save(current.copyWith(themeMode: mode)),
      failure: (failure) => Failure(failure),
    );
  }

  /// Saves preferences while preserving the theme stored in the database.
  Future<Result<void>> savePreferences(AppSettings settings) async {
    final loaded = await load();
    return loaded.when(
      success: (current) => save(
        settings.copyWith(themeMode: current.themeMode),
      ),
      failure: (failure) => Failure(failure),
    );
  }

  Future<Result<AppSettings>> _persist(AppSettings settings) async {
    try {
      if (!_db.isInitialized) {
        return Failure(
          const DatabaseFailure(message: 'Database is not initialized'),
        );
      }

      final entity = AppSettingsEntity()
        ..id = _settingsId
        ..themeMode = AppSettings.themeModeToStorage(settings.themeMode)
        ..language = settings.language
        ..remindersEnabled = settings.remindersEnabled
        ..alarmsEnabled = settings.alarmsEnabled
        ..medicineEnabled = settings.medicineEnabled
        ..dailyDigest = settings.dailyDigest
        ..appLockEnabled = settings.appLockEnabled
        ..backupEnabled = settings.backupEnabled
        ..userName = settings.userName
        ..userEmail = settings.userEmail;

      await _db.writeTxn(() async {
        await _db.isar.appSettingsEntitys.put(entity);
      });

      return Success(settings);
    } catch (e) {
      return Failure(
        DatabaseFailure(
          message: 'Failed to save settings',
          cause: e,
        ),
      );
    }
  }

  AppSettings _mapEntity(AppSettingsEntity entity) {
    final defaults = AppSettings.defaults;
    return AppSettings(
      themeMode: AppSettings.themeModeFromStorage(entity.themeMode),
      language: entity.language.isEmpty ? defaults.language : entity.language,
      remindersEnabled: entity.remindersEnabled,
      alarmsEnabled: entity.alarmsEnabled,
      medicineEnabled: entity.medicineEnabled,
      dailyDigest: entity.dailyDigest,
      appLockEnabled: entity.appLockEnabled,
      backupEnabled: entity.backupEnabled,
      userName:
          entity.userName.isEmpty ? defaults.userName : entity.userName,
      userEmail:
          entity.userEmail.isEmpty ? defaults.userEmail : entity.userEmail,
    );
  }
}
