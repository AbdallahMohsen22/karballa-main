import 'package:equatable/equatable.dart';

class RegisterEntity extends Equatable {
  final String? firstName;
  final String? lastName;
  final String? officeName;
  final String? officeAddress;
  final String? phone;
  final String? pass;
  final String? confirmPass;
  final bool? success;
  final String? message;
  final RegisterDataEntity? data;

  const RegisterEntity({
    this.firstName,
    this.lastName,
    this.officeName,
    this.officeAddress,
    this.phone,
    this.pass,
    this.confirmPass,
    this.success,
    this.message,
    this.data
  });

  @override
  List<Object?> get props =>
      [
        firstName,
        lastName,
        officeName,
        officeAddress,
        phone,
        pass,
        confirmPass,
        success,
        message,
      ];
}

class RegisterDataEntity extends Equatable {
  final String? phone;
  final String? otp;

  const RegisterDataEntity({
    this.phone,
    this.otp,
  });

  @override
  List<Object?> get props => [phone, otp];

}