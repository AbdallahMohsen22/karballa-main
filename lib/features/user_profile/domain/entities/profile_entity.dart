import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final bool? success;
  final String? message;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? profileImage;
  final String? method;

  const ProfileEntity({
    this.success,
    this.message,
    this.firstName,
    this.lastName,
    this.phone,
    this.profileImage,
    this.method,
  });

  @override
  List<Object?> get props =>
      [
        success,
        message,
        firstName,
        lastName,
        phone,
        profileImage,
        method,
      ];

}