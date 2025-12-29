// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../../../core/shared/models/units/unit_model.dart';
import '../../domain/entities/my_ads_entity.dart';

part 'my_ads_model.g.dart';

@JsonSerializable()
class MyAdsModel extends MyAdsEntity {
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final MyAdsDataModel? data;

  const MyAdsModel({
    this.success,
    this.message,
    this.data,
  });

  factory MyAdsModel.fromJson(Map<String, dynamic> json) => _$MyAdsModelFromJson(json);

  Map<String, dynamic> toJson() => _$MyAdsModelToJson(this);
}

@JsonSerializable()
class MyAdsDataModel extends MyAdsDataEntity {
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final List<MyAdDetailsModel>? myAdsList;

  const MyAdsDataModel({
    this.myAdsList,
  });

  factory MyAdsDataModel.fromJson(Map<String, dynamic> json) => _$MyAdsDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$MyAdsDataModelToJson(this);
}

@JsonSerializable()
class MyAdDetailsModel extends MyAdDetailsEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final int? id;
  @JsonKey(name: "name", includeFromJson: true, includeToJson: false)
  final String? name;
  @JsonKey(name: "product_type_id", includeFromJson: true, includeToJson: false)
  final int? productTypeId;
  @JsonKey(name: "ownership_type_id", includeFromJson: true, includeToJson: false)
  final int? ownershipTypeId;
  @JsonKey(name: "price", includeFromJson: true, includeToJson: false)
  final String? price;
  @JsonKey(name: "area", includeFromJson: true, includeToJson: false)
  final int? area;
  @JsonKey(name: "region_id", includeFromJson: true, includeToJson: false)
  final num? region;
  @JsonKey(name: "location", includeFromJson: true, includeToJson: false)
  final MyAdLocationModel? location;
  @JsonKey(name: "phone", includeFromJson: true, includeToJson: false)
  final String? phone;
  @JsonKey(name: "status", includeFromJson: true, includeToJson: false)
  final int? status;
  @JsonKey(name: "status_by_admin", includeFromJson: true, includeToJson: false)
  final String? statusByAdmin;
  @JsonKey(name: "is_distinct", includeFromJson: true, includeToJson: false)
  final int? isDistinct;
  @JsonKey(name: "video_url", includeFromJson: true, includeToJson: false)
  final String? videoUrl;
  @JsonKey(name: "owner_id", includeFromJson: true, includeToJson: false)
  final int? ownerId;
  @JsonKey(name: "category_id", includeFromJson: true, includeToJson: false)
  final int? categoryId;
  @JsonKey(name: "description", includeFromJson: true, includeToJson: false)
  final String? description;
  @JsonKey(name: "deleted_at", includeFromJson: true, includeToJson: false)
  final DateTime? deletedAt;
  @JsonKey(name: "created_at", includeFromJson: true, includeToJson: false)
  final DateTime? createdAt;
  @JsonKey(name: "updated_at", includeFromJson: true, includeToJson: false)
  final DateTime? updatedAt;
  @JsonKey(name: "is_favorite", includeFromJson: true, includeToJson: false)
  final bool? isFavorite;
  @JsonKey(name: "images", includeFromJson: true, includeToJson: false)
  final List<ImageModel>? images;

  const MyAdDetailsModel({
    this.id,
    this.name,
    this.productTypeId,
    this.ownershipTypeId,
    this.price,
    this.area,
    this.region,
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

  factory MyAdDetailsModel.fromJson(Map<String, dynamic> json) => _$MyAdDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$MyAdDetailsModelToJson(this);
}

@JsonSerializable()
class MyAdLocationModel extends MyAdLocationEntity {
  @JsonKey(name: "lat")
  final String? lat;
  @JsonKey(name: "long")
  final String? long;

  const MyAdLocationModel({
    this.lat,
    this.long,
  });

  factory MyAdLocationModel.fromJson(Map<String, dynamic> json) => _$MyAdLocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$MyAdLocationModelToJson(this);
}