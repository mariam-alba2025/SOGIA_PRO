// lib/core/result.dart
import 'errors/app_failure.dart';

/// نتيجة عملية قد تنجح أو تفشل.
///
/// استخدم pattern matching:
///
/// switch (result) {
///   Ok(:final value) => ...,
///   Err(:final failure) => ...,
/// }
///
sealed class Result<T> {
  const Result();
}

final class Ok<T> extends Result<T> {
  final T value;
  const Ok(this.value);
}

final class Err<T> extends Result<T> {
  final AppFailure failure;
  const Err(this.failure);
}

extension ResultHelpers<T> on Result<T> {
  bool get isOk => this is Ok<T>;
  bool get isErr => this is Err<T>;
}