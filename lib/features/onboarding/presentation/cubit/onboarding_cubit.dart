import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/complete_onboarding_usecase.dart';

/// Holds the index of the visible onboarding slide.
class OnboardingCubit extends Cubit<int> {
  OnboardingCubit(this._completeOnboarding) : super(0);

  final CompleteOnboardingUseCase _completeOnboarding;

  void pageChanged(int index) => emit(index);

  Future<void> complete() => _completeOnboarding();
}
