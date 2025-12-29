import 'package:equatable/equatable.dart';

class ForgetPassEntity extends Equatable {
  final String? phone;
  final bool? success;
  final String? message;
  final DataEntity? data;


  const ForgetPassEntity({
    this.phone,
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props =>
      [
        phone,
        success,
        message,
        data,
      ];
}

class DataEntity extends Equatable {
  final String? role;

  const DataEntity({
    this.role,
  });

  @override
  List<Object?> get props => [role];
}
