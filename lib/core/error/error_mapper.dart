import 'package:firebase_auth/firebase_auth.dart';

import 'exceptions.dart';
import 'failures.dart';

/// Converts any thrown error from the data layer into a user-friendly [Failure].
Failure mapErrorToFailure(Object error) {
  return switch (error) {
    Failure() => error,
    FirebaseAuthException(:final code) => AuthFailure(_authMessage(code)),
    FirebaseException(code: 'unavailable') => const NetworkFailure(),
    FirebaseException(code: 'permission-denied') => const ServerFailure(
        'You do not have permission to do that. Check your Firestore rules.',
      ),
    FirebaseException(:final message) => ServerFailure(
        message ?? 'Something went wrong. Please try again.',
      ),
    NotFoundException(:final message) => NotFoundFailure(message),
    UnauthenticatedException() => const AuthFailure('Please sign in to continue.'),
    _ => const ServerFailure(),
  };
}

String _authMessage(String code) {
  return switch (code) {
    'invalid-email' => 'The email address is not valid.',
    'user-disabled' => 'This account has been disabled.',
    'user-not-found' ||
    'wrong-password' ||
    'invalid-credential' =>
      'Incorrect email or password.',
    'email-already-in-use' => 'An account already exists with this email.',
    'weak-password' => 'The password is too weak. Use at least 6 characters.',
    'too-many-requests' => 'Too many attempts. Please try again later.',
    'network-request-failed' => 'No internet connection.',
    'operation-not-allowed' =>
      'Email/password sign-in is not enabled in Firebase.',
    _ => 'Authentication failed. Please try again.',
  };
}
