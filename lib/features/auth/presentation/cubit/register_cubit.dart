import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../domain/usecases/register_usecase.dart';
import 'auth_form_state.dart';

class RegisterCubit extends Cubit<AuthFormState> {
  RegisterCubit(this._register) : super(const AuthFormState());

  final RegisterUseCase _register;

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(const AuthFormState(status: AuthFormStatus.loading));
    final result = await _register(name: name, email: email, password: password);
    emit(switch (result) {
      Ok() => const AuthFormState(status: AuthFormStatus.success),
      Err(:final failure) => AuthFormState(
          status: AuthFormStatus.failure,
          message: failure.message,
        ),
    });
  }
}
