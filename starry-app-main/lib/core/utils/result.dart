

sealed class Result<T, E> {
  const Result();

  /// Creates a successful [Result] with the given [value].
  const factory Result.ok(T value) = Ok._;

  /// Creates an error [Result] with the given [error].
  const factory Result.error(E error) = Error._;
}

/// Success case
final class Ok<T, E> extends Result<T, E> {
  const Ok._(this.value);
  final T value;

  @override
  String toString() => 'Ok($value)';
}

/// Error case
final class Error<T, E> extends Result<T, E> {
  const Error._(this.error);
  final E error;

  @override
  String toString() => 'Error($error)';
}
