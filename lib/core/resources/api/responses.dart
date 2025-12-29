import '../../../generated/l10n.dart';

class ResponseCode {
  static const int success = 200; // Success with data
  static const int noContent = 204; // Success with no data (no content)
  static const int multipleChoices =
      300; // Displaying multiple choices for user
  static const int movedPermanently = 301; // Moved to a different URL
  static const int permanentRedirect =
      308; // Permanent redirect, method and body will not change
  static const int badRequest = 400; // Failure, API rejected request
  static const int unauthorized = 401; // Failure, user is not authorized
  static const int paymentRequired =
      402; // Might be used as part of a digital cash or micro-payment scheme
  static const int forbidden = 403; // Failure, API rejected request
  static const int notFound = 404; // Failure, not found
  static const int methodNotAllowed =
      405; // Request was made using unsupported method
  static const int internalServerError = 500; // Failure, crash in server side
  static const int badGateway = 502; // Server received an invalid response
  static const int serviceUnavailable = 503; // Server down or in maintenance
  static const int tooManyRequests =
      429; // User has sent too many requests in a given amount of time
  static const int unavailableForLegalReasons =
      451; // Denied access to the resource as a consequence of a legal demand
  static const int unprocessableEntity = 422; // Unprocessable Entity

  // Local status codes
  static const int connectionTimeout = 001; // Connection timed out
  static const int cancel = 002; // Request was cancelled
  static const int receiveTimeout = 003; // Receive timeout
  static const int sendTimeout = 004; // Send timeout
  static const int cacheError = 005; // Error related to caching
  static const int noInternetConnection = 006; // No internet connection
  static const int kDefault = 000; // Default error
}

class ResponseMessage {
  static String success = S.current.ErrorHandler_success; // Success with data
  static String noContent =
      S.current.ErrorHandler_noContent; // Success with no data (no content)
  static String multipleChoices = S.current
      .ErrorHandler_multipleChoices; // Displaying multiple choices for user
  static String movedPermanently =
      S.current.ErrorHandler_movedPermanently; // Moved to a different URL
  static String permanentRedirect = S.current
      .ErrorHandler_permanentRedirect; // Permanent redirect, method and body will not change
  static String badRequest =
      S.current.ErrorHandler_badRequestError; // Failure, API rejected request
  static String unauthorized = S.current
      .ErrorHandler_unauthorizedError; // Failure, user is not authorized
  static String paymentRequired = S.current
      .ErrorHandler_paymentRequired; // Might be used as part of a digital cash or micro-payment scheme
  static String forbidden =
      S.current.ErrorHandler_forbiddenError; // Failure, API rejected request
  static String notFound =
      S.current.ErrorHandler_notFoundError; // Failure, not found
  static String methodNotAllowed = S.current
      .ErrorHandler_methodNotAllowedError; // Request was made using unsupported method
  static String internalServerError = S.current
      .ErrorHandler_internalServerError; // Failure, crash in server side
  static String badGateway =
      S.current.ErrorHandler_badGateway; // Server received an invalid response
  static String serviceUnavailable = S
      .current.ErrorHandler_serviceUnavailable; // Server down or in maintenance
  static String tooManyRequests = S.current
      .ErrorHandler_tooManyRequests; // User has sent too many requests in a given amount of time
  static String unavailableForLegalReasons = S.current
      .ErrorHandler_unavailableForLegalReasons; // Denied access to the resource as a consequence of a legal demand
  static String unprocessableEntity =
      S.current.ErrorHandler_unprocessableContentError; // Unprocessable Entity
  // Local status codes
  static String connectionTimeout =
      S.current.ErrorHandler_timeoutError; // Connection timed out
  static String cancel =
      S.current.ErrorHandler_defaultError; // Request was cancelled
  static String receiveTimeout =
      S.current.ErrorHandler_timeoutError; // Receive timeout
  static String sendTimeout =
      S.current.ErrorHandler_timeoutError; // Send timeout
  static String cacheError =
      S.current.ErrorHandler_cacheError; // Error related to caching
  static String noInternetConnection =
      S.current.ErrorHandler_noInternetError; // No internet connection
  static String kDefault = S.current.ErrorHandler_defaultError; // Default error
}
