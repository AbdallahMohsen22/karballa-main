import 'package:equatable/equatable.dart';

import '../../../../../core/shared/models/user_data_model.dart';

class LoginEntity extends Equatable {
  final String? phone;
  final String? password;
  final bool? success;
  final String? message;
  final UserData? userData;
  final Map<String, dynamic>? error;

  const LoginEntity({
    this.phone,
    this.password,
    this.success,
    this.message,
    this.userData,
    this.error,
  });

  @override
  List<Object?> get props =>
      [phone, password, success, message, userData, error,];

}
