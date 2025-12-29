// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/categories_entity.dart';

part 'categories_model.g.dart';

@JsonSerializable()
class CategoriesModel extends CategoriesEntity {
  @JsonKey(name: "page", includeFromJson: false, includeToJson: true)
  final num? page;
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final DataModel? data;

  const CategoriesModel({
    this.page,
    this.success,
    this.message,
    this.data,
  });

  factory CategoriesModel.fromJson(Map<String, dynamic> json) => _$CategoriesModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoriesModelToJson(this);
}

@JsonSerializable()
class DataModel extends DataEntity {
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final List<CategoryDetailsModel>? categoryList;

  const DataModel({
    this.categoryList,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) => _$DataModelFromJson(json);

  Map<String, dynamic> toJson() => _$DataModelToJson(this);
}

@JsonSerializable()
class CategoryDetailsModel extends CategoryDetailsEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "name_ar", includeFromJson: true, includeToJson: false)
  final String? nameAr;
  @JsonKey(name: "name_en", includeFromJson: true, includeToJson: false)
  final String? nameEn;
  @JsonKey(name: "image", includeFromJson: true, includeToJson: false)
  final String? image;
  @JsonKey(name: "description_ar", includeFromJson: true, includeToJson: false)
  final String? descriptionAr;
  @JsonKey(name: "description_en", includeFromJson: true, includeToJson: false)
  final String? descriptionEn;

  const CategoryDetailsModel({
    this.id,
    this.nameAr,
    this.nameEn,
    this.image,
    this.descriptionAr,
    this.descriptionEn,
  });

  factory CategoryDetailsModel.fromJson(Map<String, dynamic> json) => _$CategoryDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDetailsModelToJson(this);
}

