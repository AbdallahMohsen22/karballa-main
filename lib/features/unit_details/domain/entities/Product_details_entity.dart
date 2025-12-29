import 'package:equatable/equatable.dart';

import '../../../../core/core.dart';

class ProductDetailsEntity extends Equatable {
  final num? id;
  final bool? success;
  final String? message;
  final UnitDetailsEntity? data;

  const ProductDetailsEntity({
    this.id,
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [
    id,
        success,
        message,
        data,
      ];
}
