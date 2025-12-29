import 'package:equatable/equatable.dart';

class ProductTypesEntity extends Equatable {
  final bool? success;
  final String? message;
  final List<ProductTypeDataEntity>? data;

  const ProductTypesEntity({
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [
        success,
        message,
        data,
      ];
}

class ProductTypeDataEntity extends Equatable {
  final int? id;
  final String? nameAr;
  final String? nameEn;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ProductTypeDataEntity({
    this.id,
    this.nameAr,
    this.nameEn,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        nameAr,
        nameEn,
        createdAt,
        updatedAt,
      ];
}
