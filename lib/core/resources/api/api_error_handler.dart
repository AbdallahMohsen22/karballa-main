// ignore_for_file: avoid_dynamic_calls

import 'package:dio/dio.dart';

import '../../../generated/l10n.dart';
import 'api_error_model.dart';

/// Handles API errors and returns a standardized error model.
class ApiErrorHandler {
  /// Handles a given error and returns an `ApiErrorModel` instance.
  ///
  /// If the error is a `DioException`, it checks the error type and returns a corresponding error message.
  /// If the error is not a `DioException`, it returns a generic "unexpected error" message.
  static ApiErrorModel handle(error) {
    if (error is DioException) {
      switch (error.type) {
        /// Connection error: unable to connect to the server.
        case DioExceptionType.connectionError:
          return ApiErrorModel(message: S.current.ErrorHandler_connectionError);

        /// Request cancelled by the user.
        case DioExceptionType.cancel:
          return ApiErrorModel(message: S.current.ErrorHandler_requestError);

        /// Connection timed out: unable to connect to the server within the allotted time.
        case DioExceptionType.connectionTimeout:
          return ApiErrorModel(message: S.current.ErrorHandler_connectionTimeout);

        /// Unknown error: an unexpected error occurred.
        case DioExceptionType.unknown:
          return ApiErrorModel(message: S.current.ErrorHandler_connectionToServerFailed);

        /// Receive timed out: unable to receive data from the server within the allotted time.
        case DioExceptionType.receiveTimeout:
          return ApiErrorModel(message: S.current.ErrorHandler_receiveTimeout);

        /// Bad response: the server returned an invalid response.
        case DioExceptionType.badResponse:
          return _handleError(error.response?.statusCode, error.response?.data);

        /// Send timed out: unable to send data to the server within the allotted time.
        case DioExceptionType.sendTimeout:
          return ApiErrorModel(message: S.current.ErrorHandler_sendTimeout);

        /// Default error: an unexpected error occurred.
        default:
          return ApiErrorModel(message: S.current.ErrorHandler_somethingWentWrong);
      }
    } else {
      /// Unexpected error: an unknown error occurred.
      return ApiErrorModel(message: S.current.ErrorHandler_unknownErrorOccurred);
    }
  }

  /// Handles a specific type of error (bad response) and returns an `ApiErrorModel` instance.
  ///
  /// This method is called by the `handle` method when the error type is `DioExceptionType.badResponse`.
  static ApiErrorModel _handleError(num? statusCode, error) {
    return ApiErrorModel(
      /// The error message.
      message: error['message'] ?? S.current.ErrorHandler_unknownErrorOccurred,

      /// The HTTP status code.
      statusCode: statusCode,

      /// The error data.
      errors: error['data'],
    );
  }
}
