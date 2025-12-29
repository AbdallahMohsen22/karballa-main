import '../../core.dart';

/// Custom exception for JWT-related errors
class JwtException extends AppException {
  final JwtExceptionKind exceptionKind;
  

  JwtException({
    required this.exceptionKind,
    String? message
  }) : super(AppExceptionType.jwt, message);

  @override
  String toString() {
    return 'JwtExeption {kind: $exceptionKind, message: $message}';
  }
}

enum JwtExceptionKind {
  invalidToken,
  expiredToken,
  notActive,
  parse,
  missingFeilds,
  unknown,
}
