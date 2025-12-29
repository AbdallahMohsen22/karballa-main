import '../../core.dart';

class UnknownAppException extends AppException {
  UnknownAppException({String? message})
      : super(AppExceptionType.unknown, message);

  @override
  String toString() {
    return 'UnknownAppException {message: $message}';
  }
}
