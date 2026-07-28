import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/settings/models/app_settings_model.dart';

class SettingsRepository {
  SettingsRepository(DatabaseService db);
  AppSettings _settings = AppSettings.defaults;

  Future<Result<AppSettings>> load() async => Success(_settings);

  Future<Result<void>> save(AppSettings settings) async {
    _settings = settings;
    return const Success(null);
  }

  Future<Result<void>> saveThemeMode(ThemeMode mode) async {
    _settings = _settings.copyWith(themeMode: mode);
    return const Success(null);
  }

  Future<Result<void>> savePreferences(AppSettings settings) async {
    _settings = settings.copyWith(themeMode: _settings.themeMode);
    return const Success(null);
  }
}
