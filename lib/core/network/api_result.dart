import 'package:template/core/errors/failures.dart';

/// A generic union class that represents the outcome of an operation.
/// It can be either [Success] or [Failure].
abstract class ApiResult<T> {
  const ApiResult();

  /// Executes the corresponding callback based on the actual result type.
  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  }) {
    if (this is Success<T>) {
      return success((this as Success<T>).data);
    } else if (this is FailureResult<T>) {
      return failure((this as FailureResult<T>).failure);
    }
    throw AssertionError('Invalid state in ApiResult');
  }

  /// Transforms the data if the result is successful.
  ApiResult<R> mapSuccess<R>(R Function(T data) transform) {
    return when(
      success: (data) => ApiResult.success(transform(data)),
      failure: (failure) => ApiResult.failure(failure),
    );
  }
  
  /// Helper factory constructor for successful cases.
  factory ApiResult.success(T data) = Success<T>;

  /// Helper factory constructor for failure cases.
  factory ApiResult.failure(Failure failure) = FailureResult<T>;
}

/// Represents a successful API result.
class Success<T> extends ApiResult<T> {
  final T data;
  const Success(this.data);
}

/// Represents a failed API result.
class FailureResult<T> extends ApiResult<T> {
  final Failure failure;
  const FailureResult(this.failure);
}
