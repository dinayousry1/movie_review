import 'package:shared_preferences/shared_preferences.dart';

abstract interface class OnboardingLocalDataSource {
  bool isCompleted();

  Future<void> markCompleted();
}

class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  const OnboardingLocalDataSourceImpl(this._preferences);

  static const _completedKey = 'onboarding_completed';

  final SharedPreferences _preferences;

  @override
  bool isCompleted() => _preferences.getBool(_completedKey) ?? false;

  @override
  Future<void> markCompleted() => _preferences.setBool(_completedKey, true);
}
