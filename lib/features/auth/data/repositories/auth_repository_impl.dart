import '../../../../core/utils/result.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote);

  final AuthRemoteDataSource _remote;

  @override
  Stream<AppUser?> watchAuthState() => guardStream(_remote.watchAuthState());

  @override
  AppUser? get currentUser => _remote.currentUser;

  @override
  Future<Result<AppUser>> login({required String email, required String password}) {
    return guard(() => _remote.login(email: email, password: password));
  }

  @override
  Future<Result<AppUser>> register({
    required String name,
    required String email,
    required String password,
  }) {
    return guard(() => _remote.register(name: name, email: email, password: password));
  }

  @override
  Future<Result<void>> sendPasswordResetEmail(String email) {
    return guard(() => _remote.sendPasswordResetEmail(email));
  }

  @override
  Future<Result<void>> logout() => guard(_remote.logout);
}
