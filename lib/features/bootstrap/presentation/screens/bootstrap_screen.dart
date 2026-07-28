import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/constants/app_strings.dart';
import 'package:note_alarm_app/core/extensions/context_extensions.dart';
import 'package:note_alarm_app/core/utils/responsive_helper.dart';
import 'package:note_alarm_app/core/widgets/animated_button.dart';
import 'package:note_alarm_app/core/widgets/glass_card.dart';
import 'package:note_alarm_app/core/widgets/gradient_header.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/reusable_tile.dart';
import 'package:note_alarm_app/core/widgets/search_field.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/routes/route_names.dart';

class BootstrapScreen extends StatefulWidget {
  const BootstrapScreen({super.key});

  @override
  State<BootstrapScreen> createState() => _BootstrapScreenState();
}

class _BootstrapScreenState extends State<BootstrapScreen> {
  bool _isDark = false;

  final _routes = <_RouteItem>[
    const _RouteItem('Splash', RouteNames.splash, Icons.rocket_launch_rounded, 'Phase 2'),
    const _RouteItem('Onboarding', RouteNames.onboarding, Icons.slideshow_rounded, 'Phase 2'),
    const _RouteItem(AppStrings.home, RouteNames.home, Icons.home_rounded, 'Phase 3'),
    const _RouteItem(AppStrings.notes, RouteNames.notes, Icons.note_rounded, 'Phase 4'),
    const _RouteItem(AppStrings.reminder, RouteNames.reminder, Icons.notifications_rounded, 'Phase 5'),
    const _RouteItem(AppStrings.alarm, RouteNames.alarm, Icons.alarm_rounded, 'Phase 6'),
    const _RouteItem(AppStrings.calendar, RouteNames.calendar, Icons.calendar_month_rounded, 'Phase 7'),
    const _RouteItem(AppStrings.todo, RouteNames.todo, Icons.checklist_rounded, 'Phase 8'),
    const _RouteItem(AppStrings.habit, RouteNames.habit, Icons.track_changes_rounded, 'Phase 9'),
    const _RouteItem(AppStrings.journal, RouteNames.journal, Icons.menu_book_rounded, 'Phase 10'),
    const _RouteItem(AppStrings.expense, RouteNames.expense, Icons.account_balance_wallet_rounded, 'Phase 11'),
    const _RouteItem(AppStrings.medicine, RouteNames.medicine, Icons.medication_rounded, 'Phase 12'),
    const _RouteItem(AppStrings.pomodoro, RouteNames.pomodoro, Icons.timer_rounded, 'Phase 13'),
    const _RouteItem(AppStrings.statistics, RouteNames.statistics, Icons.bar_chart_rounded, 'Phase 14'),
    const _RouteItem(AppStrings.settings, RouteNames.settings, Icons.settings_rounded, 'Phase 15'),
  ];

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: _isDark ? ThemeData.dark(useMaterial3: true) : Theme.of(context),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: ModernAppBar(
              title: AppStrings.appName,
              showGradient: true,
              actions: [
                IconButton(
                  tooltip: _isDark ? 'Light mode' : 'Dark mode',
                  onPressed: () => setState(() => _isDark = !_isDark),
                  icon: Icon(_isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
                ),
              ],
            ),
            body: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: ResponsiveHelper.contentMaxWidth(context),
                ),
                child: ListView(
                  padding: context.contentPadding,
                  children: [
                    GradientHeader(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.appName,
                            style: context.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary,
                            ),
                          ).animate().fadeIn().slideY(begin: 0.2),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            AppStrings.appTagline,
                            style: context.textTheme.bodyLarge?.copyWith(
                              color: context.colorScheme.onSurface.withValues(alpha: 0.7),
                            ),
                          ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
                          const SizedBox(height: AppSpacing.lg),
                          Text(
                            'Phase 1 — Foundation Ready',
                            style: context.textTheme.labelLarge?.copyWith(
                              color: AppColors.secondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ).animate().fadeIn(delay: 200.ms),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const SearchField(hint: 'Search modules...'),
                    const SizedBox(height: AppSpacing.lg),
                    GlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SectionTitle(title: 'Design System Preview'),
                          const SizedBox(height: AppSpacing.sm),
                          Wrap(
                            spacing: AppSpacing.sm,
                            runSpacing: AppSpacing.sm,
                            children: [
                              _ColorChip('Primary', AppColors.primary),
                              _ColorChip('Secondary', AppColors.secondary),
                              _ColorChip('Accent', AppColors.accent),
                              _ColorChip('Error', AppColors.error),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AnimatedButton(
                            label: 'Show Snackbar',
                            icon: Icons.check_circle_outline_rounded,
                            onPressed: () => context.showAppSnackBar(
                              'Productivity Pro foundation is ready!',
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),
                    const SizedBox(height: AppSpacing.xl),
                    const SectionTitle(title: 'Module Routes'),
                    const SizedBox(height: AppSpacing.sm),
                    ..._routes.asMap().entries.map((entry) {
                      final item = entry.value;
                      return ReusableTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                          child: Icon(item.icon, color: AppColors.primary, size: 20),
                        ),
                        title: item.label,
                        subtitle: item.phase,
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => context.push(item.route),
                      )
                          .animate()
                          .fadeIn(delay: Duration(milliseconds: 50 * entry.key))
                          .slideX(begin: 0.05);
                    }),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RouteItem {
  const _RouteItem(this.label, this.route, this.icon, this.phase);

  final String label;
  final String route;
  final IconData icon;
  final String phase;
}

class _ColorChip extends StatelessWidget {
  const _ColorChip(this.label, this.color);

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppColors.radius),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}
