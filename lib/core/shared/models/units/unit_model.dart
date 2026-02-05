// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../../core.dart';

part 'unit_model.g.dart';

@JsonSerializable()
class UnitModel extends UnitEntity {
  @JsonKey(name: "page", includeFromJson: false, includeToJson: true)
  final num? page;
  @JsonKey(
      name: "product_type_id",
      includeFromJson: false,
      includeToJson: true,
      includeIfNull: false)
  final num? productTypeId;
  @JsonKey(
      name: "category_id",
      includeFromJson: false,
      includeToJson: true,
      includeIfNull: false)
  final num? categoryId;
  @JsonKey(
      name: "region_id",
      includeFromJson: false,
      includeToJson: true,
      includeIfNull: false)
  final num? regionId;
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final UnitDataModel? data;

  const UnitModel(
      {this.page,
      this.productTypeId,
      this.categoryId,
      this.success,
      this.message,
      this.data,
      this.regionId});

  factory UnitModel.fromJson(Map<String, dynamic> json) =>
      _$UnitModelFromJson(json);

  Map<String, dynamic> toJson() => _$UnitModelToJson(this);
}

@JsonSerializable()
class UnitDataModel extends UnitDataEntity {
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final List<UnitDetailsModel>? unitDetails;

  const UnitDataModel({
    this.unitDetails,
  });

  factory UnitDataModel.fromJson(Map<String, dynamic> json) =>
      _$UnitDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$UnitDataModelToJson(this);
}

@JsonSerializable()
class UnitDetailsModel extends UnitDetailsEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "name", includeFromJson: true, includeToJson: false)
  final String? name;
  @JsonKey(name: "product_type_id", includeFromJson: true, includeToJson: false)
  final num? productTypeId;
  @JsonKey(
      name: "ownership_type_id", includeFromJson: true, includeToJson: false)
  final num? ownershipTypeId;
  @JsonKey(name: "price", includeFromJson: true, includeToJson: false)
  final String? price;
  @JsonKey(name: "area", includeFromJson: true, includeToJson: false)
  final num? area;
  @JsonKey(name: "region_id", includeFromJson: true, includeToJson: false)
  final num? regionId;
  @JsonKey(name: "location", includeFromJson: true, includeToJson: false)
  final LocationModel? location;
  @JsonKey(name: "phone", includeFromJson: true, includeToJson: false)
  final String? phone;
  @JsonKey(name: "status", includeFromJson: true, includeToJson: false)
  final num? status;
  @JsonKey(name: "video_url", includeFromJson: true, includeToJson: false)
  final String? videoUrl;
  @JsonKey(name: "owner_id", includeFromJson: true, includeToJson: false)
  final num? ownerId;
  @JsonKey(name: "category_id", includeFromJson: true, includeToJson: false)
  final num? categoryId;
  @JsonKey(name: "description", includeFromJson: true, includeToJson: false)
  final String? description;
  @JsonKey(
      name: "reviews_avg_rating", includeFromJson: true, includeToJson: false)
  final String? reviewsAvgRating;
  @JsonKey(name: "is_favorite", includeFromJson: true, includeToJson: false)
  final bool? isFavorite;
  @JsonKey(name: "is_distinct", includeFromJson: true, includeToJson: false)
  final num? isDistinct;
  @JsonKey(name: "images", includeFromJson: true, includeToJson: false)
  final List<ImageModel>? images;
  @JsonKey(name: "owner", includeFromJson: true, includeToJson: false)
  final OwnerModel? owner;
  @JsonKey(name: "reviews", includeFromJson: true, includeToJson: false)
  final List<ReviewsModel>? reviews;
  @JsonKey(name: "category", includeFromJson: true, includeToJson: false)
  final CategoryModel? category;
  @JsonKey(name: "created_at", includeFromJson: true, includeToJson: false)
  final DateTime? createdAt;
  @JsonKey(name: "updated_at", includeFromJson: true, includeToJson: false)
  final DateTime? updatedAt;
  @JsonKey(name: "share_number", includeFromJson: true, includeToJson: false)
  final int? shareNumber;
  @JsonKey(name: "deletion_log", includeFromJson: true, includeToJson: false)
  final DeletionLogModel? deletionLog;

  const UnitDetailsModel({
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

  factory UnitDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$UnitDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$UnitDetailsModelToJson(this);
}

@JsonSerializable()
class ImageModel extends ImageEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "path", includeFromJson: true, includeToJson: false)
  final String? path;
  @JsonKey(name: "product_id", includeFromJson: true, includeToJson: false)
  final num? productId;

  const ImageModel({
    this.id,
    this.path,
    this.productId,
  });

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);

  Map<String, dynamic> toJson() => _$ImageModelToJson(this);
}

@JsonSerializable()
class LocationModel extends LocationEntity {
  @JsonKey(name: "lat", includeFromJson: true, includeToJson: false)
  final String? lat;
  @JsonKey(name: "long", includeFromJson: true, includeToJson: false)
  final String? long;

  const LocationModel({
    this.lat,
    this.long,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) => LocationModel(
        lat: json['lat']?.toString(),
        long: (json['long'] ?? json['lang'])?.toString(),
      );

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);
}

@JsonSerializable()
class OwnerModel extends OwnerEntity {
  @JsonKey(name: "first_name", includeFromJson: true, includeToJson: false)
  final String? firstName;
  @JsonKey(name: "last_name", includeFromJson: true, includeToJson: false)
  final String? lastName;
  @JsonKey(name: "office_name", includeFromJson: true, includeToJson: false)
  final String? officeName;
  @JsonKey(name: "role", includeFromJson: true, includeToJson: false)
  final String? role;
  @JsonKey(name: "phone", includeFromJson: true, includeToJson: false)
  final String? phone;
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "image", includeFromJson: true, includeToJson: false)
  final String? image;

  const OwnerModel({
    this.firstName,
    this.lastName,
    this.officeName,
    this.role,
    this.phone,
    this.id,
    this.image,
  }) : super(
          firstName: firstName,
          lastName: lastName,
          officeName: officeName,
          role: role,
          phone: phone,
          id: id,
          image: image,
        );

  factory OwnerModel.fromJson(Map<String, dynamic> json) => OwnerModel(
        firstName: json['first_name'] as String?,
        lastName: json['last_name'] as String?,
        officeName: json['office_name'] as String?,
        role: json['role'] as String?,
        phone: json['phone'] as String?,
        id: json['id'] as num?,
        image: json['image'] as String?,
      );

  Map<String, dynamic> toJson() => _$OwnerModelToJson(this);
}

@JsonSerializable()
class CategoryModel extends CategoryEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "name_en", includeFromJson: true, includeToJson: false)
  final String? nameEn;
  @JsonKey(name: "name_ar", includeFromJson: true, includeToJson: false)
  final String? nameAr;

  const CategoryModel({
    this.id,
    this.nameEn,
    this.nameAr,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}

@JsonSerializable()
class DeletionLogModel extends DeletionLogEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "user_id", includeFromJson: true, includeToJson: false)
  final num? userId;
  @JsonKey(name: "product_id", includeFromJson: true, includeToJson: false)
  final num? productId;
  @JsonKey(name: "product_name", includeFromJson: true, includeToJson: false)
  final String? productName;
  @JsonKey(name: "reason", includeFromJson: true, includeToJson: false)
  final String? reason;
  @JsonKey(name: "created_at", includeFromJson: true, includeToJson: false)
  final DateTime? createdAt;
  @JsonKey(name: "updated_at", includeFromJson: true, includeToJson: false)
  final DateTime? updatedAt;

  const DeletionLogModel({
    this.id,
    this.userId,
    this.productId,
    this.productName,
    this.reason,
    this.createdAt,
    this.updatedAt,
  });

  factory DeletionLogModel.fromJson(Map<String, dynamic> json) =>
      _$DeletionLogModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeletionLogModelToJson(this);
}
