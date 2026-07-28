import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/constants/app_strings.dart';
import 'package:note_alarm_app/core/services/backup_actions.dart';
import 'package:note_alarm_app/core/widgets/app_bottom_sheet.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:note_alarm_app/core/widgets/reusable_tile.dart';
import 'package:note_alarm_app/features/settings/providers/settings_provider.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final settings = context.watch<SettingsProvider>();

    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: const BoxDecoration(
                gradient: AppColors.headerGradient,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                    child: Text(
                      settings.userName.isNotEmpty
                          ? settings.userName[0].toUpperCase()
                          : '?',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    settings.userName,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  Text(
                    settings.userEmail,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.6),
                        ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                children: [
                  ReusableTile(
                    leading: const Icon(Icons.person_outline_rounded),
                    title: AppStrings.profile,
                    onTap: () {
                      Navigator.pop(context);
                      context.push(RouteNames.profile);
                    },
                  ),
                  ReusableTile(
                    leading: const Icon(Icons.bar_chart_rounded),
                    title: AppStrings.statistics,
                    onTap: () {
                      Navigator.pop(context);
                      context.push(RouteNames.statistics);
                    },
                  ),
                  const Divider(indent: 16, endIndent: 16),
                  ReusableTile(
                    leading: const Icon(Icons.upload_rounded),
                    title: AppStrings.exportData,
                    onTap: () {
                      Navigator.pop(context);
                      BackupActions.exportData(context);
                    },
                  ),
                  ReusableTile(
                    leading: const Icon(Icons.download_rounded),
                    title: AppStrings.importData,
                    onTap: () {
                      Navigator.pop(context);
                      BackupActions.importData(context);
                    },
                  ),
                  const Divider(indent: 16, endIndent: 16),
                  ReusableTile(
                    leading: const Icon(Icons.star_outline_rounded),
                    title: AppStrings.rateApp,
                    onTap: () {
                      Navigator.pop(context);
                      AppSnackBar.show(context, 'Thank you for your support!');
                    },
                  ),
                  ReusableTile(
                    leading: const Icon(Icons.share_rounded),
                    title: AppStrings.shareApp,
                    onTap: () {
                      Navigator.pop(context);
                      Share.share(
                        'Try Productivity Pro — an offline productivity app for notes, reminders, habits, and more.',
                      );
                    },
                  ),
                  ReusableTile(
                    leading: const Icon(Icons.feedback_outlined),
                    title: AppStrings.feedback,
                    onTap: () {
                      Navigator.pop(context);
                      AppBottomSheet.show(
                        context: context,
                        title: AppStrings.feedback,
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Text(
                            'Send us your feedback at support@productivitypro.app',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      );
                    },
                  ),
                  ReusableTile(
                    leading: const Icon(Icons.info_outline_rounded),
                    title: AppStrings.about,
                    onTap: () {
                      Navigator.pop(context);
                      context.push(RouteNames.about);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
