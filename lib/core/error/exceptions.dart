/// Thrown by data sources when a requested document does not exist.
class NotFoundException implements Exception {
  const NotFoundException([this.message = 'The requested item was not found.']);

  final String message;
}

/// Thrown when an action requires a signed-in user and there is none.
class UnauthenticatedException implements Exception {
  const UnauthenticatedException();
}
