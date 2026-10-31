import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/reset_password_usecase.dart';
import 'auth_form_state.dart';

class LoginCubit extends Cubit<AuthFormState> {
  LoginCubit(this._login, this._resetPassword) : super(const AuthFormState());

  final LoginUseCase _login;
  final ResetPasswordUseCase _resetPassword;

  Future<void> login({required String email, required String password}) async {
    emit(const AuthFormState(status: AuthFormStatus.loading));
    final result = await _login(email: email, password: password);
    emit(switch (result) {
      Ok() => const AuthFormState(status: AuthFormStatus.success),
      Err(:final failure) => AuthFormState(
          status: AuthFormStatus.failure,
          message: failure.message,
        ),
    });
  }

  Future<void> resetPassword(String email) async {
    emit(const AuthFormState(status: AuthFormStatus.loading));
    final result = await _resetPassword(email);
    emit(switch (result) {
      Ok() => AuthFormState(
          status: AuthFormStatus.resetEmailSent,
          message: 'Password reset link sent to ${email.trim()}',
        ),
      Err(:final failure) => AuthFormState(
          status: AuthFormStatus.failure,
          message: failure.message,
        ),
    });
  }
}
