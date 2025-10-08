/// Sealed class to represent different API response states
sealed class ApiResponse<T> {
  const ApiResponse();

  /// Successful response with data
  const factory ApiResponse.success(T data) = Success<T>;

  /// Error response with HTTP status code and message
  const factory ApiResponse.error(int code, String message) = Error<T>;

  /// Exception occurred during the request
  const factory ApiResponse.exception(Object throwable) = Exception<T>;

  /// Loading state (can be used for UI states)
  const factory ApiResponse.loading() = Loading<T>;

  /// Check if response is successful
  bool get isSuccess => this is Success<T>;

  /// Check if response is error
  bool get isError => this is Error<T>;

  /// Check if response is exception
  bool get isException => this is Exception<T>;

  /// Check if response is loading
  bool get isLoading => this is Loading<T>;

  /// Get data if successful, null otherwise
  T? getDataOrNull() => switch (this) {
        Success<T> success => success.data,
        _ => null,
      };

  T getData() {
    if (this is Success<T>) {
      return (this as Success<T>).data;
    } else {
      throw StateError('No data available');
    }
  }

  /// Get error message if error or exception, null otherwise
  String? getErrorMessage() => switch (this) {
        Error<T> error => error.message,
        Exception<T> exception => exception.throwable.toString(),
        _ => null,
      };

  /// Execute action if response is successful
  ApiResponse<T> onSuccess(void Function(T data) action) {
    if (this is Success<T>) {
      action((this as Success<T>).data);
    }
    return this;
  }

  /// Execute action if response is error
  ApiResponse<T> onError(void Function(int code, String message) action) {
    if (this is Error<T>) {
      final error = this as Error<T>;
      action(error.code, error.message);
    }
    return this;
  }

  /// Execute action if response is exception
  ApiResponse<T> onException(void Function(Object throwable) action) {
    if (this is Exception<T>) {
      action((this as Exception<T>).throwable);
    }
    return this;
  }

  /// Execute action if response is loading
  ApiResponse<T> onLoading(void Function() action) {
    if (this is Loading<T>) {
      action();
    }
    return this;
  }

  /// Map successful response data to another type
  ApiResponse<R> map<R>(R Function(T data) transform) => switch (this) {
        Success<T> success => ApiResponse.success(transform(success.data)),
        Error<T> error => ApiResponse.error(error.code, error.message),
        Exception<T> exception => ApiResponse.exception(exception.throwable),
        Loading<T> _ => ApiResponse.loading(),
      };

  /// Fold the response into a single value
  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(int code, String message) onError,
    required R Function(Object throwable) onException,
    required R Function() onLoading,
  }) =>
      switch (this) {
        Success<T> success => onSuccess(success.data),
        Error<T> error => onError(error.code, error.message),
        Exception<T> exception => onException(exception.throwable),
        Loading<T> _ => onLoading(),
      };
}

/// Successful response with data
final class Success<T> extends ApiResponse<T> {
  const Success(this.data);

  final T data;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Success<T> &&
          runtimeType == other.runtimeType &&
          data == other.data;

  @override
  int get hashCode => data.hashCode;

  @override
  String toString() => 'Success(data: $data)';
}

/// Error response with HTTP status code and message
final class Error<T> extends ApiResponse<T> {
  const Error(this.code, this.message);

  final int code;
  final String message;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Error<T> &&
          runtimeType == other.runtimeType &&
          code == other.code &&
          message == other.message;

  @override
  int get hashCode => code.hashCode ^ message.hashCode;

  @override
  String toString() => 'Error(code: $code, message: $message)';
}

/// Exception occurred during the request
final class Exception<T> extends ApiResponse<T> {
  const Exception(this.throwable);

  final Object throwable;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Exception<T> &&
          runtimeType == other.runtimeType &&
          throwable == other.throwable;

  @override
  int get hashCode => throwable.hashCode;

  @override
  String toString() => 'Exception(throwable: $throwable)';
}

/// Loading state
final class Loading<T> extends ApiResponse<T> {
  const Loading();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Loading<T> && runtimeType == other.runtimeType;

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'Loading()';
}
