import 'package:equatable/equatable.dart';

enum AuthFormStatus { initial, loading, success, failure, resetEmailSent }

/// Shared state of the login and register forms.
class AuthFormState extends Equatable {
  const AuthFormState({this.status = AuthFormStatus.initial, this.message});

  final AuthFormStatus status;
  final String? message;

  bool get isLoading => status == AuthFormStatus.loading;

  @override
  List<Object?> get props => [status, message];
}
