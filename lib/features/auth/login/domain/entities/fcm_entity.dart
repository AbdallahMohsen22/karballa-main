import 'package:equatable/equatable.dart';

class FcmEntity extends Equatable {
  final String? fcmDeviceToken;
  final bool? success;
  final String? message;

  const FcmEntity({
    this.fcmDeviceToken,
    this.success,
    this.message,
  });

  @override
  List<Object?> get props => [fcmDeviceToken, success, message];
}
