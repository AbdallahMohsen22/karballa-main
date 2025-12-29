abstract class AppException implements Exception {
  const AppException(this.appExceptionType, [this.message, this.cause]);

  final AppExceptionType appExceptionType;
  final String? message;
  final Object? cause;

  String get humanReadableMessage => message ?? "An unexpected error occurred";
}

enum AppExceptionType {
  jwt,
  validation,
  unknown,
}
