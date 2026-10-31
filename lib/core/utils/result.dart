import '../error/error_mapper.dart';
import '../error/failures.dart';

/// Either a successful value ([Ok]) or a [Failure] ([Err]).
sealed class Result<T> {
  const Result();

  R fold<R>(R Function(Failure failure) onFailure, R Function(T data) onSuccess) {
    return switch (this) {
      Ok<T>(:final data) => onSuccess(data),
      Err<T>(:final failure) => onFailure(failure),
    };
  }
}

final class Ok<T> extends Result<T> {
  const Ok(this.data);

  final T data;
}

final class Err<T> extends Result<T> {
  const Err(this.failure);

  final Failure failure;
}

/// Runs [action] and wraps its outcome in a [Result], mapping errors to failures.
Future<Result<T>> guard<T>(Future<T> Function() action) async {
  try {
    return Ok(await action());
  } catch (error) {
    return Err(mapErrorToFailure(error));
  }
}

/// Maps every error emitted by [stream] to a [Failure].
///
/// Uses [Stream.handleError] rather than a [StreamTransformer] because the
/// stream usually carries a model subtype (e.g. `Stream<MovieModel>` typed as
/// `Stream<Movie>`), and `transform` rejects a transformer built for the
/// declared type at runtime.
Stream<T> guardStream<T>(Stream<T> stream) {
  return stream.handleError(
    (Object error, StackTrace stackTrace) =>
        Error.throwWithStackTrace(mapErrorToFailure(error), stackTrace),
  );
}

/// Extracts a readable message from an error emitted by a guarded stream.
String errorMessageOf(Object error) => mapErrorToFailure(error).message;
