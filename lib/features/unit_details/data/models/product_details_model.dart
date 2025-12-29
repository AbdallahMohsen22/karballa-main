// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../../../core/core.dart';
import '../../domain/entities/Product_details_entity.dart';

part 'product_details_model.g.dart';

@JsonSerializable()
class ProductDetailsModel extends ProductDetailsEntity {
  @JsonKey(name: "id", includeFromJson: false, includeToJson: true)
  final num? id;
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final UnitDetailsModel? data;

  const ProductDetailsModel({
    this.id,
    this.success,
    this.message,
    this.data,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) => _$ProductDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDetailsModelToJson(this);
}