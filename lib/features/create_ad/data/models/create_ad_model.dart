//ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/create_ad_entity.dart';

part 'create_ad_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class CreateAdModel extends CreateAdEntity {
  @JsonKey(includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? name;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final num? productTypeId;
  @JsonKey(includeFromJson: false, includeToJson: true, includeIfNull: false)
  final num? ownershipTypeId;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final num? price;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? area;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final num? regionId;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final Map<String, num>? location;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? phone;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final num? ownerId;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final num? categoryId;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? description;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final List<String>? images;
  @JsonKey(includeFromJson: false, includeToJson: true)
  final String? videoUrl;

  const CreateAdModel({
    this.success,
    this.message,
    this.name,
    this.productTypeId,
    this.ownershipTypeId,
    this.price,
    this.area,
    this.regionId,
    this.location,
    this.phone,
    this.ownerId,
    this.categoryId,
    this.description,
    this.images,
    this.videoUrl,
  });

  factory CreateAdModel.fromJson(Map<String, dynamic> json) =>
      _$CreateAdModelFromJson(json);

  Map<String, dynamic> toJson() => _$CreateAdModelToJson(this);
}
