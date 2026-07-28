import 'package:isar_community/isar.dart';

part 'app_settings_entity.g.dart';

/// Persists app-level preferences (theme, language, notifications, profile).
@collection
class AppSettingsEntity {
  Id id = 0;

  String themeMode = 'system';

  String language = 'English';

  bool remindersEnabled = true;

  bool alarmsEnabled = true;

  bool medicineEnabled = true;

  bool dailyDigest = false;

  bool appLockEnabled = false;

  bool backupEnabled = false;

  String userName = 'Alex Rivera';

  String userEmail = 'alex@productivitypro.app';
}
