import 'package:equatable/equatable.dart';

class DeleteAccountEntity extends Equatable {
  final String? method;
  final num? status;
  final String? message;

  const DeleteAccountEntity({
    this.method,
    this.status,
    this.message,
  });

  @override
  List<Object?> get props => [method, status, message,];
}