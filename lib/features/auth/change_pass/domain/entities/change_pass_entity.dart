import 'package:equatable/equatable.dart';

class ChangePassEntity extends Equatable {
  final String? phone;
  final String? pass;
  final String? confirmPass;
  final bool? success;
  final String? message;

  const ChangePassEntity({
    this.phone,
    this.pass,
    this.confirmPass,
    this.success,
    this.message,
  });

  @override
  List<Object?> get props => [
        phone,
        pass,
        confirmPass,
    success,
        message,
      ];
}
