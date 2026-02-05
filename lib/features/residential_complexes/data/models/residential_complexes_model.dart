//ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';
import '../../../../core/shared/models/units/unit_model.dart';

import '../../domain/entities/residential_complexes_entity.dart';

part 'residential_complexes_model.g.dart';

@JsonSerializable()
class ResidentialComplexesModel extends ResidentialComplexesEntity {
  @JsonKey(name: "page", includeFromJson: false, includeToJson: true)
  final num? page;
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final ResidentialComplexesDataModel? data;

  const ResidentialComplexesModel({
    this.page,
    this.success,
    this.message,
    this.data,
  });

  factory ResidentialComplexesModel.fromJson(Map<String, dynamic> json) =>
      _$ResidentialComplexesModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResidentialComplexesModelToJson(this);
}

@JsonSerializable()
class ResidentialComplexesDataModel extends ResidentialComplexesDataEntity {
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final List<ResidentialComplexesDetailsModel>? officesList;

  const ResidentialComplexesDataModel({
    this.officesList,
  });

  factory ResidentialComplexesDataModel.fromJson(Map<String, dynamic> json) =>
      _$ResidentialComplexesDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResidentialComplexesDataModelToJson(this);
}

@JsonSerializable()
class ResidentialComplexesDetailsModel
    extends ResidentialComplexesDetailsEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "name_ar", includeFromJson: true, includeToJson: false)
  final String? nameAr;
  @JsonKey(name: "name_en", includeFromJson: true, includeToJson: false)
  final String? nameEn;
  @JsonKey(name: "user_name", includeFromJson: true, includeToJson: false)
  final String? userName;
  @JsonKey(name: "video_url", includeFromJson: true, includeToJson: false)
  final String? videoUrl;
  @JsonKey(
      name: "short_description_ar", includeFromJson: true, includeToJson: false)
  final String? shortDescriptionAr;
  @JsonKey(
      name: "short_description_en", includeFromJson: true, includeToJson: false)
  final String? shortDescriptionEn;
  @JsonKey(name: "description_ar", includeFromJson: true, includeToJson: false)
  final String? descriptionAr;
  @JsonKey(name: "description_en", includeFromJson: true, includeToJson: false)
  final String? descriptionEn;
  @JsonKey(name: "whatsapp_number", includeFromJson: true, includeToJson: false)
  final String? whatsappNumber;
  @JsonKey(name: "image", includeFromJson: true, includeToJson: false)
  final String? image;
  @JsonKey(name: "publisher_name", includeFromJson: true, includeToJson: false)
  final String? publisherName;
  @JsonKey(
      name: "publisher_avatar", includeFromJson: true, includeToJson: false)
  final String? publisherAvatar;
  @JsonKey(name: "created_at", includeFromJson: true, includeToJson: false)
  final String? createdAt;
  @JsonKey(name: "building_images", includeFromJson: true, includeToJson: false)
  final List<BuildingImagesModel>? buildingImages;
  @JsonKey(name: "posts", includeFromJson: true, includeToJson: false)
  final List<PostModel>? posts;

  @JsonKey(name: "location", includeFromJson: true, includeToJson: false)
  final LocationModel? location;

  const ResidentialComplexesDetailsModel({
    this.id,
    this.nameAr,
    this.nameEn,
    this.userName,
    this.videoUrl,
    this.shortDescriptionAr,
    this.shortDescriptionEn,
    this.descriptionAr,
    this.descriptionEn,
    this.whatsappNumber,
    this.image,
    this.publisherName,
    this.publisherAvatar,
    this.createdAt,
    this.buildingImages,
    this.posts,
    this.location,
  });

  factory ResidentialComplexesDetailsModel.fromJson(
          Map<String, dynamic> json) =>
      _$ResidentialComplexesDetailsModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ResidentialComplexesDetailsModelToJson(this);
}

@JsonSerializable()
class BuildingImagesModel extends BuildingImagesEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "image", includeFromJson: true, includeToJson: false)
  final String? image;
  @JsonKey(
      name: "residential_complex_id",
      includeFromJson: true,
      includeToJson: false)
  final int? residentialComplexId;
  @JsonKey(name: "created_at", includeFromJson: true, includeToJson: false)
  final String? createdAt;
  const BuildingImagesModel({
    this.id,
    this.residentialComplexId,
    this.image,
    this.createdAt,
  });

  factory BuildingImagesModel.fromJson(Map<String, dynamic> json) =>
      _$BuildingImagesModelFromJson(json);
}

@JsonSerializable()
class PostModel extends PostEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "image", includeFromJson: true, includeToJson: false)
  final String? image;
  @JsonKey(name: "description_ar", includeFromJson: true, includeToJson: false)
  final String? descriptionAr;
  @JsonKey(name: "description_en", includeFromJson: true, includeToJson: false)
  final String? descriptionEn;
  @JsonKey(name: "created_at", includeFromJson: true, includeToJson: false)
  final String? createdAt;
  @JsonKey(name: "share_number", includeFromJson: true, includeToJson: false)
  final int? shareNumber;
  @JsonKey(
      name: "residential_complex_id",
      includeFromJson: true,
      includeToJson: false)
  final int? residentialComplexId;

  const PostModel(
      {this.id,
      this.residentialComplexId,
      this.image,
      this.createdAt,
      this.descriptionAr,
      this.descriptionEn,
      this.shareNumber});

  factory PostModel.fromJson(Map<String, dynamic> json) =>
      _$PostModelFromJson(json);
}
