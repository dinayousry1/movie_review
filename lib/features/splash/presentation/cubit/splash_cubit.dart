import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/domain/usecases/watch_auth_state_usecase.dart';
import '../../../onboarding/domain/usecases/is_onboarding_completed_usecase.dart';

enum SplashDestination { onboarding, login, main }

/// Emits where the app should go once the splash animation is over.
class SplashCubit extends Cubit<SplashDestination?> {
  SplashCubit(this._isOnboardingCompleted, this._watchAuthState) : super(null);

  static const _minimumDisplayTime = Duration(milliseconds: 2200);

  final IsOnboardingCompletedUseCase _isOnboardingCompleted;
  final WatchAuthStateUseCase _watchAuthState;

  Future<void> start() async {
    final (_, user) = await (
      Future<void>.delayed(_minimumDisplayTime),
      _watchAuthState().first.catchError((_) => null),
    ).wait;

    if (isClosed) return;
    if (!_isOnboardingCompleted()) {
      emit(SplashDestination.onboarding);
    } else {
      emit(user == null ? SplashDestination.login : SplashDestination.main);
    }
  }
}
