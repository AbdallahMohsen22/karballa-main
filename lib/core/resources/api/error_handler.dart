import 'package:dio/dio.dart';

import '../../core.dart';

class ErrorHandler implements Exception {
  late Failure failure;

  ErrorHandler.handle(error) {
    if (error is DioException) {
      // dio error so its an error from response of the API or from dio itself
      failure = _handleError(error);
    } else {
      // default error
      // failure = DataSource.kDefault.getFailure();
      failure = _handleError(error);
    }
  }
}

Failure _handleError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
      return DataSource.connectionTimeout.getFailure();
    case DioExceptionType.sendTimeout:
      return DataSource.sendTimeout.getFailure();
    case DioExceptionType.receiveTimeout:
      return DataSource.receiveTimeout.getFailure();
    case DioExceptionType.badResponse:
      if (error.response != null) {
        if (error.response!.statusCode == 422) {
          return DataSource.unprocessableEntity.getFailure();
        }
        return Failure(error.response!.statusCode ?? 0,
            error.response!.data["message"] ?? "Unkown error occurred");
      } else {
        return DataSource.kDefault.getFailure();
      }
    case DioExceptionType.cancel:
      return DataSource.cancel.getFailure();
    default:
      if (error.response != null) {
        return Failure(error.response!.statusCode ?? 0,
            error.response!.data["message"] ?? "Unkown error occurred");
      } else {
        return DataSource.kDefault.getFailure();
      }
  }
}
