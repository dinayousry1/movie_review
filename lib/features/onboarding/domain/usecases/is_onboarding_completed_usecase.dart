import '../repositories/onboarding_repository.dart';

class IsOnboardingCompletedUseCase {
  const IsOnboardingCompletedUseCase(this._repository);

  final OnboardingRepository _repository;

  bool call() => _repository.isCompleted();
}
