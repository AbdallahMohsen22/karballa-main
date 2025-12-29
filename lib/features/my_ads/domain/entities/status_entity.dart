import 'package:equatable/equatable.dart';

class StatusEntity extends Equatable {
  final num? productId;
  final String? method;
  final bool? success;
  final String? message;

  const StatusEntity({
    this.productId,
    this.method,
    this.success,
    this.message,
  });

  @override
  List<Object?> get props => [productId, method, success, message,];

}