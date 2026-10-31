import '../../../../core/utils/result.dart';
import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  const RegisterUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<AppUser>> call({
    required String name,
    required String email,
    required String password,
  }) {
    return _repository.register(
      name: name.trim(),
      email: email.trim(),
      password: password,
    );
  }
}
