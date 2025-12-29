//ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/product_types_entity.dart';

part 'product_types_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ProductTypesModel extends ProductTypesEntity {
  @JsonKey(includeToJson: false)
  final bool? success;
  @JsonKey(includeToJson: false)
  final String? message;
  @JsonKey(includeToJson: false)
  final List<ProductTypeDataModel>? data;

  const ProductTypesModel({
    this.success,
    this.message,
    this.data,
  });

  factory ProductTypesModel.fromJson(Map<String, dynamic> json) =>
      _$ProductTypesModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductTypesModelToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake)
class ProductTypeDataModel extends ProductTypeDataEntity {
  @JsonKey(includeToJson: false)
  final int? id;
  @JsonKey(includeToJson: false)
  final String? nameAr;
  @JsonKey(includeToJson: false)
  final String? nameEn;
  @JsonKey(includeToJson: false)
  final DateTime? createdAt;
  @JsonKey(includeToJson: false)
  final DateTime? updatedAt;

  const ProductTypeDataModel({
    this.id,
    this.nameAr,
    this.nameEn,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductTypeDataModel.fromJson(Map<String, dynamic> json) =>
      _$ProductTypeDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductTypeDataModelToJson(this);
}
