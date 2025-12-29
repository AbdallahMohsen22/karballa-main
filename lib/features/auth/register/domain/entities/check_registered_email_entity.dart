import 'package:equatable/equatable.dart';

class CheckRegisteredEmailEntity extends Equatable {
  final String? email;
  final num? status;
  final String? success;
  final Map<String, dynamic>? error;

  const CheckRegisteredEmailEntity({
    this.email,
    this.status,
    this.success,
    this.error,
  });

  @override
  List<Object?> get props => [
        email,
        status,
        success,
        error,
      ];
}
