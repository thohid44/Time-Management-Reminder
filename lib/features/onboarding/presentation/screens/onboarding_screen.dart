import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/constants/app_strings.dart';
import 'package:note_alarm_app/core/widgets/animated_button.dart';
import 'package:note_alarm_app/features/onboarding/data/models/onboarding_page_data.dart';
import 'package:note_alarm_app/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:note_alarm_app/features/onboarding/presentation/widgets/onboarding_page_widget.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  static const _pages = [
    OnboardingPageData(
      title: 'Capture Ideas',
      description:
          'Write notes anytime, anywhere — fully offline and always at your fingertips.',
      icon: Icons.edit_note_rounded,
      color: AppColors.primary,
    ),
    OnboardingPageData(
      title: 'Never Miss a Moment',
      description:
          'Set smart reminders and alarms so important tasks never slip through the cracks.',
      icon: Icons.notifications_active_rounded,
      color: AppColors.secondary,
    ),
    OnboardingPageData(
      title: 'Stay Organized',
      description:
          'Manage calendar, tasks, habits, and more — your entire productivity flow in one app.',
      icon: Icons.dashboard_customize_rounded,
      color: AppColors.accent,
    ),
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  void _next() {
    if (_isLastPage) {
      _finish();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _finish() {
    context.read<OnboardingProvider>().completeOnboarding();
    context.go(RouteNames.home);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _finish,
                child: const Text(AppStrings.skip),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  return OnboardingPageWidget(data: _pages[index]);
                },
              ),
            ),
            OnboardingIndicator(
              count: _pages.length,
              currentIndex: _currentPage,
            ),
            const SizedBox(height: AppSpacing.xl),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              child: AnimatedButton(
                label: _isLastPage ? AppStrings.getStarted : AppStrings.next,
                icon: _isLastPage
                    ? Icons.rocket_launch_rounded
                    : Icons.arrow_forward_rounded,
                expand: true,
                onPressed: _next,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}
