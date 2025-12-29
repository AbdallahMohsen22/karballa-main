import 'package:equatable/equatable.dart';

class RegionsEntity extends Equatable {
  final bool? success;
  final String? message;
  final List<RegionDataEntity>? data;

  const RegionsEntity({
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [success, message, data];
}

class RegionDataEntity extends Equatable {
  final num? id;
  final String? nameAr;
  final String? nameEn;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const RegionDataEntity({
    this.id,
    this.nameAr,
    this.nameEn,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [id, nameAr, nameEn, createdAt, updatedAt];
}
