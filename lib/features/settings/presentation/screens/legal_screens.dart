import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/constants/app_strings.dart';
import 'package:note_alarm_app/core/widgets/glass_card.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/routes/route_names.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ModernAppBar(
        title: 'About',
        showGradient: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go(RouteNames.settings),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Center(
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    Icons.bolt_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  AppStrings.appName,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  AppStrings.appTagline,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.6),
                      ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Version ${AppStrings.appVersion}',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          GlassCard(
            child: Text(
              'Productivity Pro is an offline-first productivity suite. '
              'Manage notes, reminders, alarms, tasks, habits, journal, '
              'expenses, medicine schedules, and focus sessions — all in one place.\n\n'
              'This build is UI-only with in-memory dummy data for prototyping.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.5,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _StaticLegalScreen(
      title: 'Privacy Policy',
      body:
          'Productivity Pro respects your privacy.\n\n'
          '1. Offline-first\n'
          'All data in this UI prototype stays on your device in memory '
          'and is not sent to any server.\n\n'
          '2. No account required\n'
          'This demo does not collect personal information beyond what you '
          'enter in profile fields locally.\n\n'
          '3. Future versions\n'
          'If online sync is added later, you will be asked for explicit consent '
          'and can review updated policies.\n\n'
          '4. Contact\n'
          'Questions: privacy@productivitypro.app',
    );
  }
}

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _StaticLegalScreen(
      title: 'Terms of Service',
      body:
          'By using Productivity Pro you agree to these terms.\n\n'
          '1. Personal use\n'
          'The app is provided for personal productivity management.\n\n'
          '2. No warranties\n'
          'This UI prototype is provided “as is” without warranty of any kind.\n\n'
          '3. Data responsibility\n'
          'You are responsible for any information you enter. '
          'Dummy data may be cleared when the app restarts.\n\n'
          '4. Changes\n'
          'Terms may be updated as features ship. Continued use means you accept '
          'the latest version.\n\n'
          '5. Contact\n'
          'legal@productivitypro.app',
    );
  }
}

class _StaticLegalScreen extends StatelessWidget {
  const _StaticLegalScreen({
    required this.title,
    required this.body,
  });

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ModernAppBar(
        title: title,
        showGradient: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go(RouteNames.settings),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          GlassCard(
            child: Text(
              body,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.55,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
