import 'package:equatable/equatable.dart';

class DeleteMyAdEntity extends Equatable {
  final num? productId;
  final String? reason;
  final bool? success;
  final String? message;

  const DeleteMyAdEntity({
    this.productId,
    this.reason,
    this.success,
    this.message,
  });

  @override
  List<Object?> get props => [productId, reason, success, message,];

}