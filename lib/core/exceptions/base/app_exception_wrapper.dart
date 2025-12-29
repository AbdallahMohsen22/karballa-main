import 'dart:async';

import 'app_exception.dart';


class AppExceptionWrapper {
  AppExceptionWrapper({
    required this.appException,
    this.exceptionCompleter,
    this.doOnRetry,
    this.overrideMessage,
    this.maxRetryAttempts = 3,
  });

  final AppException appException;
  final Completer<void>? exceptionCompleter;
  final Future<void> Function()? doOnRetry;
  final String? overrideMessage;
  final num maxRetryAttempts;

  Future<void> retryWithBackoff() async {
    int attempt = 0;
    while (attempt < maxRetryAttempts) {
      try {
        await doOnRetry?.call();
        return;
      } catch (_) {
        attempt++;
        await Future.delayed(Duration(milliseconds: 500 * attempt));
      }
    }
    throw appException; // Rethrow after max attempts
  }

  @override
  String toString() {
    return 'AppExceptionWrapper(appException: $appException, exceptionCompleter: $exceptionCompleter, doOnRetry: $doOnRetry, overrideMessage: $overrideMessage)';
  }
}
