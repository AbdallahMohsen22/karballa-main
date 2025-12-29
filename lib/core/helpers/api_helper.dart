import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../core.dart';

/// Executes a provided asynchronous function while checking for internet connectivity.
///
/// If the device is connected to the internet, it attempts to run the function and
/// returns either the successful result wrapped in `Right` or an error wrapped in `Left`.
///
/// If there's no internet connection, it immediately returns a "no internet connection" failure.
Future<Either<Failure, T>> executeAndHandleError<T>(
  Future<T> Function() function,
) async {
  final result = await Connectivity().checkConnectivity();

  if (result.contains(ConnectivityResult.mobile) ||
      result.contains(ConnectivityResult.wifi) ||
      result.contains(ConnectivityResult.ethernet)) {
    try {
      final response = await function();
      return Right(response);
    } on Failure catch (error) {
      final failure = ErrorHandler.handle(error).failure;
      return Left(failure);
    } on DioException catch (error) {
// Handle Dio-specific exceptions.
      final failure = ErrorHandler.handle(error).failure;
      return Left(failure);
    }
  } else {
    return left(DataSource.noInternetConnection.getFailure());
  }
}
