import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/constants/app_strings.dart';
import 'package:note_alarm_app/core/services/backup_actions.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:note_alarm_app/features/settings/presentation/widgets/settings_widgets.dart';
import 'package:note_alarm_app/features/settings/providers/settings_provider.dart';
import 'package:note_alarm_app/features/settings/providers/theme_provider.dart';
import 'package:note_alarm_app/features/shell/presentation/widgets/shell_tab_scaffold.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final theme = context.watch<ThemeProvider>();

    return ShellTabScaffold(
      title: AppStrings.settings,
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          ProfileHeaderCard(
            name: settings.userName,
            email: settings.userEmail,
            onTap: () => context.push(RouteNames.profile),
          ),
          const SettingsSectionHeader(title: 'Appearance'),
          SettingsGroupCard(
            children: [
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Theme',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppSpacing.md),
              ThemeModeSelector(
                selected: theme.themeMode,
                onSelected: theme.setThemeMode,
              ),
              const SizedBox(height: AppSpacing.md),
              SettingsNavTile(
                icon: Icons.language_rounded,
                title: 'Language',
                subtitle: settings.language,
                onTap: () => _showLanguagePicker(context, settings),
              ),
            ],
          ),
          const SettingsSectionHeader(title: 'Notifications'),
          SettingsGroupCard(
            children: [
              SettingsToggleTile(
                icon: Icons.notifications_active_rounded,
                title: 'Reminders',
                subtitle: 'Alert for upcoming reminders',
                value: settings.remindersEnabled,
                onChanged: settings.setRemindersEnabled,
              ),
              const Divider(height: 1),
              SettingsToggleTile(
                icon: Icons.alarm_rounded,
                title: 'Alarms',
                subtitle: 'Play sound for alarms',
                value: settings.alarmsEnabled,
                onChanged: settings.setAlarmsEnabled,
              ),
              const Divider(height: 1),
              SettingsToggleTile(
                icon: Icons.medication_rounded,
                title: 'Medicine reminders',
                subtitle: 'Daily medicine schedule alerts',
                value: settings.medicineEnabled,
                onChanged: settings.setMedicineEnabled,
              ),
              const Divider(height: 1),
              SettingsToggleTile(
                icon: Icons.email_outlined,
                title: 'Daily digest',
                subtitle: 'Summary of today’s progress',
                value: settings.dailyDigest,
                onChanged: settings.setDailyDigest,
              ),
            ],
          ),
          const SettingsSectionHeader(title: 'Security & Backup'),
          SettingsGroupCard(
            children: [
              SettingsToggleTile(
                icon: Icons.lock_outline_rounded,
                title: 'App Lock',
                subtitle: 'Require PIN when opening app',
                value: settings.appLockEnabled,
                onChanged: (value) {
                  settings.setAppLockEnabled(value);
                  AppSnackBar.show(
                    context,
                    value
                        ? 'App Lock enabled (UI placeholder)'
                        : 'App Lock disabled',
                  );
                },
              ),
              const Divider(height: 1),
              SettingsToggleTile(
                icon: Icons.cloud_upload_outlined,
                title: 'Local backup',
                subtitle: 'Save a JSON backup on this device',
                value: settings.backupEnabled,
                onChanged: (value) async {
                  settings.setBackupEnabled(value);
                  if (value) {
                    await BackupActions.autoBackupIfEnabled(context);
                  } else if (context.mounted) {
                    AppSnackBar.show(context, 'Local backup disabled');
                  }
                },
              ),
              const Divider(height: 1),
              SettingsNavTile(
                icon: Icons.restore_rounded,
                title: 'Restore backup',
                subtitle: 'Import a JSON backup file',
                onTap: () => BackupActions.importData(context),
              ),
            ],
          ),
          const SettingsSectionHeader(title: 'About'),
          SettingsGroupCard(
            children: [
              SettingsNavTile(
                icon: Icons.info_outline_rounded,
                title: 'About',
                subtitle: 'Version ${AppStrings.appVersion}',
                onTap: () => context.push(RouteNames.about),
              ),
              const Divider(height: 1),
              SettingsNavTile(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Policy',
                onTap: () => context.push(RouteNames.privacy),
              ),
              const Divider(height: 1),
              SettingsNavTile(
                icon: Icons.gavel_rounded,
                title: 'Terms of Service',
                onTap: () => context.push(RouteNames.terms),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, SettingsProvider settings) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Text(
                  'Select Language',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              ...SettingsProvider.languages.map((language) {
                final selected = language == settings.language;
                return ListTile(
                  title: Text(language),
                  trailing: selected
                      ? const Icon(Icons.check_rounded, color: Colors.green)
                      : null,
                  onTap: () {
                    settings.setLanguage(language);
                    Navigator.pop(context);
                    AppSnackBar.show(
                      context,
                      'Language set to $language (UI only)',
                    );
                  },
                );
              }),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        );
      },
    );
  }
}
