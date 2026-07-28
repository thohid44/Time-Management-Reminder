import 'dart:async';

import 'package:flutter/material.dart';
import 'package:note_alarm_app/features/settings/data/settings_repository.dart';
import 'package:note_alarm_app/features/settings/models/app_settings_model.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsProvider({
    AppSettings initialSettings = AppSettings.defaults,
    SettingsRepository? repository,
  })  : _settings = initialSettings,
        _repository = repository;

  final SettingsRepository? _repository;
  AppSettings _settings;

  AppSettings get settings => _settings;

  String get userName => _settings.userName;
  String get userEmail => _settings.userEmail;
  String get language => _settings.language;
  bool get remindersEnabled => _settings.remindersEnabled;
  bool get alarmsEnabled => _settings.alarmsEnabled;
  bool get medicineEnabled => _settings.medicineEnabled;
  bool get dailyDigest => _settings.dailyDigest;
  bool get appLockEnabled => _settings.appLockEnabled;
  bool get backupEnabled => _settings.backupEnabled;

  static const languages = [
    'English',
    'বাংলা',
    'Español',
    'Français',
    'Deutsch',
  ];

  void applySettings(AppSettings settings) {
    _settings = settings;
    notifyListeners();
  }

  Future<void> load() async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.load();
    result.when(
      success: (settings) {
        _settings = settings;
        notifyListeners();
      },
      failure: (failure) {
        debugPrint('Settings load failed: ${failure.message}');
      },
    );
  }

  void updateProfile({String? name, String? email}) {
    if (name == null && email == null) return;
    _settings = _settings.copyWith(
      userName: name,
      userEmail: email,
    );
    notifyListeners();
    unawaited(_persist());
  }

  void setLanguage(String language) {
    if (_settings.language == language) return;
    _settings = _settings.copyWith(language: language);
    notifyListeners();
    unawaited(_persist());
  }

  void setRemindersEnabled(bool value) {
    if (_settings.remindersEnabled == value) return;
    _settings = _settings.copyWith(remindersEnabled: value);
    notifyListeners();
    unawaited(_persist());
  }

  void setAlarmsEnabled(bool value) {
    if (_settings.alarmsEnabled == value) return;
    _settings = _settings.copyWith(alarmsEnabled: value);
    notifyListeners();
    unawaited(_persist());
  }

  void setMedicineEnabled(bool value) {
    if (_settings.medicineEnabled == value) return;
    _settings = _settings.copyWith(medicineEnabled: value);
    notifyListeners();
    unawaited(_persist());
  }

  void setDailyDigest(bool value) {
    if (_settings.dailyDigest == value) return;
    _settings = _settings.copyWith(dailyDigest: value);
    notifyListeners();
    unawaited(_persist());
  }

  void setAppLockEnabled(bool value) {
    if (_settings.appLockEnabled == value) return;
    _settings = _settings.copyWith(appLockEnabled: value);
    notifyListeners();
    unawaited(_persist());
  }

  void setBackupEnabled(bool value) {
    if (_settings.backupEnabled == value) return;
    _settings = _settings.copyWith(backupEnabled: value);
    notifyListeners();
    unawaited(_persist());
  }

  Future<void> _persist() async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.savePreferences(_settings);
    result.when(
      success: (_) {},
      failure: (failure) {
        debugPrint('Settings persist failed: ${failure.message}');
      },
    );
  }
}
