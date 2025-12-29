// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/status_entity.dart';

part 'status_model.g.dart';

@JsonSerializable()
class StatusModel extends StatusEntity {
  @JsonKey(name: "product_id", includeFromJson: false, includeToJson: true)
  final num? productId;
  @JsonKey(name: "_method", includeFromJson: false, includeToJson: true)
  final String? method;
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;

  const StatusModel({
    this.productId,
    this.method,
    this.success,
    this.message,
  });

  factory StatusModel.fromJson(Map<String, dynamic> json) => _$StatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$StatusModelToJson(this);


}