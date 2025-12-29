import 'package:equatable/equatable.dart';

class ResetPassEntity extends Equatable {
  final String? email;
  final num? status;
  final bool? success;
  final Map<String, dynamic>? error;
  final String? otp;

  const ResetPassEntity({
    this.email,
    this.status,
    this.success,
    this.error,
    this.otp,
  });

  @override
  List<Object?> get props => [
        email,
        status,
        success,
        error,
        otp,
      ];
}
