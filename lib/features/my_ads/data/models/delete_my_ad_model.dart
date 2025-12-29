// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/delete_my_ad_entity.dart';

part 'delete_my_ad_model.g.dart';

@JsonSerializable()
class DeleteMyAdModel extends DeleteMyAdEntity {
  @JsonKey(name: "product_id", includeFromJson: false, includeToJson: true)
  final num? productId;
  @JsonKey(name: "reason", includeFromJson: false, includeToJson: true)
  final String? reason;
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;

  const DeleteMyAdModel({
    this.productId,
    this.reason,
    this.success,
    this.message,
  });

  factory DeleteMyAdModel.fromJson(Map<String, dynamic> json) => _$DeleteMyAdModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteMyAdModelToJson(this);


}