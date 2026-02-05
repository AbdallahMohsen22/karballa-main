import 'package:equatable/equatable.dart';

import '../../core.dart';

class UnitEntity extends Equatable {
  final num? page;
  final num? productTypeId;
  final num? categoryId;
  final num? regionId;
  final bool? success;
  final String? message;
  final UnitDataEntity? data;

  const UnitEntity({
    this.page,
    this.productTypeId,
    this.categoryId,
    this.success,
    this.message,
    this.data,
    this.regionId,
  });

  @override
  List<Object?> get props => [
        productTypeId,
        categoryId,
        page,
        success,
        message,
        data,
      ];
}

class UnitDataEntity extends Equatable {
  final List<UnitDetailsEntity>? unitDetails;

  const UnitDataEntity({
    this.unitDetails,
  });

  @override
  List<Object?> get props => [unitDetails];
}

class UnitDetailsEntity extends Equatable {
  final num? id;
  final String? name;
  final num? productTypeId;
  final num? ownershipTypeId;
  final String? price;
  final num? area;
  final num? regionId;
  final LocationEntity? location;
  final String? phone;
  final num? status;
  final String? videoUrl;
  final num? ownerId;
  final num? categoryId;
  final String? description;
  final String? reviewsAvgRating;
  final bool? isFavorite;
  final num? isDistinct;
  final List<ImageEntity>? images;
  final OwnerEntity? owner;
  final List<ReviewsEntity>? reviews;
  final CategoryEntity? category;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? shareNumber;
  final DeletionLogEntity? deletionLog;

  const UnitDetailsEntity({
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
    this.videoUrl,
    this.ownerId,
    this.categoryId,
    this.description,
    this.reviewsAvgRating,
    this.isFavorite,
    this.isDistinct,
    this.images,
    this.owner,
    this.reviews,
    this.category,
    this.createdAt,
    this.updatedAt,
    this.shareNumber,
    this.deletionLog,
  });

  @override
  List<Object?> get props => [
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
        videoUrl,
        ownerId,
        categoryId,
        description,
        reviewsAvgRating,
        isFavorite,
        isDistinct,
        images,
        owner,
        reviews,
        category,
        createdAt,
        updatedAt,
      ];
}

class ImageEntity extends Equatable {
  final num? id;
  final String? path;
  final num? productId;

  const ImageEntity({
    this.id,
    this.path,
    this.productId,
  });

  @override
  List<Object?> get props => [
        id,
        path,
        productId,
      ];
}

class LocationEntity extends Equatable {
  final String? lat;
  final String? long;

  const LocationEntity({
    this.lat,
    this.long,
  });

  @override
  List<Object?> get props => [
        lat,
        long,
      ];
}

class OwnerEntity extends Equatable {
  final String? firstName;
  final String? lastName;
  final String? officeName;
  final String? role;
  final String? phone;
  final num? id;
  final String? image;

  const OwnerEntity({
    this.firstName,
    this.lastName,
    this.phone,
    this.id,
    this.officeName,
    this.role,
    this.image,
  });

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        officeName,
        role,
        phone,
        id,
        image,
      ];
}

class CategoryEntity extends Equatable {
  final num? id;
  final String? nameEn;
  final String? nameAr;

  const CategoryEntity({
    this.id,
    this.nameEn,
    this.nameAr,
  });

  @override
  List<Object?> get props => [
        id,
        nameEn,
        nameAr,
      ];
}

class DeletionLogEntity extends Equatable {
  final num? id;
  final num? userId;
  final num? productId;
  final String? productName;
  final String? reason;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const DeletionLogEntity({
    this.id,
    this.userId,
    this.productId,
    this.productName,
    this.reason,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        productId,
        productName,
        reason,
        createdAt,
        updatedAt,
      ];
}
