import 'dart:async';

import 'package:flutter/material.dart';
import 'package:note_alarm_app/features/settings/data/settings_repository.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeProvider({
    ThemeMode initialThemeMode = ThemeMode.system,
    SettingsRepository? repository,
  })  : _themeMode = initialThemeMode,
        _repository = repository;

  final SettingsRepository? _repository;
  ThemeMode _themeMode;

  ThemeMode get themeMode => _themeMode;

  String get themeLabel {
    switch (_themeMode) {
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
      case ThemeMode.system:
        return 'System';
    }
  }

  void applyThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    unawaited(_persist());
  }

  Future<void> _persist() async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.saveThemeMode(_themeMode);
    result.when(
      success: (_) {},
      failure: (failure) {
        debugPrint('Theme persist failed: ${failure.message}');
      },
    );
  }
}
