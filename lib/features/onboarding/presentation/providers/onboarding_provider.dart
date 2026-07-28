import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:note_alarm_app/features/onboarding/data/onboarding_repository.dart';

class OnboardingProvider extends ChangeNotifier {
  OnboardingProvider({
    bool hasCompletedOnboarding = false,
    OnboardingRepository? repository,
  })  : _hasCompletedOnboarding = hasCompletedOnboarding,
        _repository = repository;

  final OnboardingRepository? _repository;
  bool _hasCompletedOnboarding;

  bool get hasCompletedOnboarding => _hasCompletedOnboarding;

  void completeOnboarding() {
    if (_hasCompletedOnboarding) return;
    _hasCompletedOnboarding = true;
    notifyListeners();
    unawaited(_persist(true));
  }

  void resetOnboarding() {
    if (!_hasCompletedOnboarding) return;
    _hasCompletedOnboarding = false;
    notifyListeners();
    unawaited(_persist(false));
  }

  Future<void> _persist(bool completed) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.setCompleted(completed);
    result.when(
      success: (_) {},
      failure: (failure) {
        debugPrint('Onboarding persist failed: ${failure.message}');
      },
    );
  }
}
