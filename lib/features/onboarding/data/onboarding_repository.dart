import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists onboarding completion in SharedPreferences.
class OnboardingRepository {
  OnboardingRepository(this._prefs);

  final SharedPreferences _prefs;

  static const String completedKey = 'onboarding_completed';

  bool isCompleted() => _prefs.getBool(completedKey) ?? false;

  Future<Result<void>> setCompleted(bool completed) async {
    try {
      await _prefs.setBool(completedKey, completed);
      return const Success(null);
    } catch (e) {
      return Failure(
        StorageFailure(
          message: 'Failed to save onboarding state',
          cause: e,
        ),
      );
    }
  }

  Future<Result<void>> reset() => setCompleted(false);
}
