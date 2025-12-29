import 'package:equatable/equatable.dart';

class OwnershipTypesEntity extends Equatable {
  final bool? success;
  final String? message;
  final List<OwnershipTypeDataEntity>? data;

  const OwnershipTypesEntity({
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

class OwnershipTypeDataEntity extends Equatable {
  final num? id;
  final String? nameAr;
  final String? nameEn;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const OwnershipTypeDataEntity({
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
