import '../../core.dart';

class DefaultExceptionMapper implements ExceptionMapper<AppException> {
  @override
  AppException map(Object? exception) {
    if (exception is AppException) {
      return exception;
    }
    return UnknownAppException(message: exception.toString());
  }
}
