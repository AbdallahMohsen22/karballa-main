// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/search_entity.dart';

part 'search_model.g.dart';

@JsonSerializable()
class SearchModel extends SearchEntity {
  @JsonKey(name: "categoryName", includeFromJson: false, includeToJson: true)
  final String? categoryName;
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final SearchDataModel? data;

  const SearchModel({
    this.categoryName,
    this.success,
    this.message,
    this.data,
  });

  factory SearchModel.fromJson(Map<String, dynamic> json) => _$SearchModelFromJson(json);

  Map<String, dynamic> toJson() => _$SearchModelToJson(this);
}

@JsonSerializable()
class SearchDataModel extends SearchDataEntity {
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final List<SearchPropertyDetailsModel>? myAdsList;

  const SearchDataModel({
    this.myAdsList,
  });

  factory SearchDataModel.fromJson(Map<String, dynamic> json) => _$SearchDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$SearchDataModelToJson(this);
}

@JsonSerializable()
class SearchPropertyDetailsModel extends SearchPropertyDetailsEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final int? id;
  @JsonKey(name: "name", includeFromJson: true, includeToJson: false)
  final String? name;
  @JsonKey(name: "type", includeFromJson: true, includeToJson: false)
  final String? type;
  @JsonKey(name: "price", includeFromJson: true, includeToJson: false)
  final String? price;
  @JsonKey(name: "area", includeFromJson: true, includeToJson: false)
  final int? area;
  @JsonKey(name: "region_id", includeFromJson: true, includeToJson: false)
  final num? regionId;
  @JsonKey(name: "location", includeFromJson: true, includeToJson: false)
  final SearchPropertyLocationModel? location;
  @JsonKey(name: "phone", includeFromJson: true, includeToJson: false)
  final String? phone;
  @JsonKey(name: "status", includeFromJson: true, includeToJson: false)
  final int? status;
  @JsonKey(name: "owner_id", includeFromJson: true, includeToJson: false)
  final int? ownerId;
  @JsonKey(name: "category_id", includeFromJson: true, includeToJson: false)
  final int? categoryId;
  @JsonKey(name: "description", includeFromJson: true, includeToJson: false)
  final String? description;
  @JsonKey(name: "is_favorite", includeFromJson: true, includeToJson: false)
  final bool? isFavorite;

  const SearchPropertyDetailsModel({
    this.id,
    this.name,
    this.type,
    this.price,
    this.area,
    this.regionId,
    this.location,
    this.phone,
    this.status,
    this.ownerId,
    this.categoryId,
    this.description,
    this.isFavorite,
  });

  factory SearchPropertyDetailsModel.fromJson(Map<String, dynamic> json) => _$SearchPropertyDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$SearchPropertyDetailsModelToJson(this);
}

@JsonSerializable()
class SearchPropertyLocationModel extends SearchPropertyLocationEntity {
  @JsonKey(name: "lat")
  final String? lat;
  @JsonKey(name: "long")
  final String? long;

  const SearchPropertyLocationModel({
    this.lat,
    this.long,
  });

  factory SearchPropertyLocationModel.fromJson(Map<String, dynamic> json) => _$SearchPropertyLocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$SearchPropertyLocationModelToJson(this);
}