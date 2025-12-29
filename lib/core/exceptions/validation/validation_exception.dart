import '../../core.dart';

class ValidationException extends AppException {
  final ValidationExceptionKind exeptionKind;

  ValidationException({required this.exeptionKind}) : super(AppExceptionType.validation);

  @override
  String get humanReadableMessage {
    switch (exeptionKind) {
      case ValidationExceptionKind.invalidEmail:
        return "The email address is invalid";
      case ValidationExceptionKind.emptyEmail:
        return "Email cannot be empty";
      case ValidationExceptionKind.invalidPassword:
        return "Password is invalid";
      case ValidationExceptionKind.emptyPassword:
        return "Password cannot be empty";
      case ValidationExceptionKind.passwordsAreNotMatch:
        return "Passwords do not match";
    }
  }

  @override
  String toString() {
    return 'ValidationExeption {exeptionKind: $exeptionKind}';
  }
}

enum ValidationExceptionKind {
  invalidEmail,
  emptyEmail,
  invalidPassword,
  emptyPassword,
  passwordsAreNotMatch,
}
