import 'package:flutter/material.dart';

/// Domain settings shared by ThemeProvider and SettingsProvider.
class AppSettings {
  const AppSettings({
    required this.themeMode,
    required this.language,
    required this.remindersEnabled,
    required this.alarmsEnabled,
    required this.medicineEnabled,
    required this.dailyDigest,
    required this.appLockEnabled,
    required this.backupEnabled,
    required this.userName,
    required this.userEmail,
  });

  final ThemeMode themeMode;
  final String language;
  final bool remindersEnabled;
  final bool alarmsEnabled;
  final bool medicineEnabled;
  final bool dailyDigest;
  final bool appLockEnabled;
  final bool backupEnabled;
  final String userName;
  final String userEmail;

  static const defaults = AppSettings(
    themeMode: ThemeMode.system,
    language: 'English',
    remindersEnabled: true,
    alarmsEnabled: true,
    medicineEnabled: true,
    dailyDigest: false,
    appLockEnabled: false,
    backupEnabled: false,
    userName: 'Alex Rivera',
    userEmail: 'alex@productivitypro.app',
  );

  AppSettings copyWith({
    ThemeMode? themeMode,
    String? language,
    bool? remindersEnabled,
    bool? alarmsEnabled,
    bool? medicineEnabled,
    bool? dailyDigest,
    bool? appLockEnabled,
    bool? backupEnabled,
    String? userName,
    String? userEmail,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
      remindersEnabled: remindersEnabled ?? this.remindersEnabled,
      alarmsEnabled: alarmsEnabled ?? this.alarmsEnabled,
      medicineEnabled: medicineEnabled ?? this.medicineEnabled,
      dailyDigest: dailyDigest ?? this.dailyDigest,
      appLockEnabled: appLockEnabled ?? this.appLockEnabled,
      backupEnabled: backupEnabled ?? this.backupEnabled,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
    );
  }

  static String themeModeToStorage(ThemeMode mode) => switch (mode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      };

  static ThemeMode themeModeFromStorage(String value) => switch (value) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };
}
