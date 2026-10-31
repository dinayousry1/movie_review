import '../../../../core/utils/result.dart';
import '../entities/app_user.dart';

abstract interface class AuthRepository {
  /// Emits the signed-in user (or `null`) whenever auth state or profile changes.
  Stream<AppUser?> watchAuthState();

  AppUser? get currentUser;

  Future<Result<AppUser>> login({required String email, required String password});

  Future<Result<AppUser>> register({
    required String name,
    required String email,
    required String password,
  });

  Future<Result<void>> sendPasswordResetEmail(String email);

  Future<Result<void>> logout();
}
