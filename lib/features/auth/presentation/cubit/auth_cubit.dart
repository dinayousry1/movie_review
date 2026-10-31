import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/watch_auth_state_usecase.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthState extends Equatable {
  const AuthState._(this.status, [this.user]);

  const AuthState.unknown() : this._(AuthStatus.unknown);

  const AuthState.authenticated(AppUser user) : this._(AuthStatus.authenticated, user);

  const AuthState.unauthenticated() : this._(AuthStatus.unauthenticated);

  final AuthStatus status;
  final AppUser? user;

  @override
  List<Object?> get props => [status, user];
}

/// App-wide session state, kept in sync with Firebase Auth.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(WatchAuthStateUseCase watchAuthState, this._logout)
      : super(const AuthState.unknown()) {
    _subscription = watchAuthState().listen(
      (user) => emit(
        user == null ? const AuthState.unauthenticated() : AuthState.authenticated(user),
      ),
      onError: (_) => emit(const AuthState.unauthenticated()),
    );
  }

  final LogoutUseCase _logout;
  late final StreamSubscription<AppUser?> _subscription;

  Future<void> logout() => _logout();

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
