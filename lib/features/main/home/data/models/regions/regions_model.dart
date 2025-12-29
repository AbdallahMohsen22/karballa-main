// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/regions_entity.dart';

part 'regions_model.g.dart';

@JsonSerializable()
class RegionsModel extends RegionsEntity {
  @JsonKey(name: "success")
  final bool? success;
  @JsonKey(name: "message")
  final String? message;
  @JsonKey(name: "data")
  final List<RegionDataModel>? data;

  const RegionsModel({
    this.success,
    this.message,
    this.data,
  });

  factory RegionsModel.fromJson(Map<String, dynamic> json) => _$RegionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegionsModelToJson(this);
}

@JsonSerializable()
class RegionDataModel extends RegionDataEntity {
  @JsonKey(name: "id")
  final num? id;
  @JsonKey(name: "name_ar")
  final String? nameAr;
  @JsonKey(name: "name_en")
  final String? nameEn;
  @JsonKey(name: "created_at")
  final DateTime? createdAt;
  @JsonKey(name: "updated_at")
  final DateTime? updatedAt;

  const RegionDataModel({
    this.id,
    this.nameAr,
    this.nameEn,
    this.createdAt,
    this.updatedAt,
  });

  factory RegionDataModel.fromJson(Map<String, dynamic> json) => _$RegionDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegionDataModelToJson(this);
}
