import 'package:equatable/equatable.dart';

class VerifyAccountEntity extends Equatable {
  final String? phone;
  final num? code;
  final bool? success;
  final String? message;

  const VerifyAccountEntity({
    this.phone,
    this.code,
    this.success,
    this.message,
  });

  @override
  List<Object?> get props => [
        phone,
        code,
    success,
        message,
      ];
}
