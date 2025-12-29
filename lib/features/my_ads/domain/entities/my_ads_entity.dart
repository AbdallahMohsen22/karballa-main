import 'package:equatable/equatable.dart';

import '../../../../core/shared/entities/unit_entity.dart';

class MyAdsEntity extends Equatable {
  final bool? success;
  final String? message;
  final MyAdsDataEntity? data;

  const MyAdsEntity({
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [success, message, data,];

}

class MyAdsDataEntity extends Equatable {
  final List<MyAdDetailsEntity>? myAdsList;

  const MyAdsDataEntity({
    this.myAdsList,
  });

  @override
  List<Object?> get props => [myAdsList,];

}

class MyAdDetailsEntity extends Equatable {
  final num? id;
  final String? name;
  final num? productTypeId;
  final num? ownershipTypeId;
  final String? price;
  final num? area;
  final num? regionId;
  final MyAdLocationEntity? location;
  final String? phone;
  final num? status;
  final String? statusByAdmin;
  final num? isDistinct;
  final String? videoUrl;
  final num? ownerId;
  final num? categoryId;
  final String? description;
  final DateTime? deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool? isFavorite;
  final List<ImageEntity>? images;


  const MyAdDetailsEntity({
    this.id,
    this.name,
    this.productTypeId,
    this.ownershipTypeId,
    this.price,
    this.area,
    this.regionId,
    this.location,
    this.phone,
    this.status,
    this.statusByAdmin,
    this.isDistinct,
    this.videoUrl,
    this.ownerId,
    this.categoryId,
    this.description,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.isFavorite,
    this.images
  });

  @override
  List<Object?> get props =>
      [
        id,
        name,
        productTypeId,
        ownershipTypeId,
        price,
        area,
        regionId,
        location,
        phone,
        status,
        statusByAdmin,
        isDistinct,
        videoUrl,
        ownerId,
        categoryId,
        description,
        deletedAt,
        createdAt,
        updatedAt,
        isFavorite,
      ];

}

class MyAdLocationEntity extends Equatable {
  final String? lat;
  final String? long;

  const MyAdLocationEntity({
    this.lat,
    this.long,
  });

  @override
  List<Object?> get props => [lat, long];

}
