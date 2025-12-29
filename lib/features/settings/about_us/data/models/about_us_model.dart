// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/about_us_entity.dart';

part 'about_us_model.g.dart';

@JsonSerializable()
class AboutUsModel extends AboutUsEntity {
  @JsonKey(name: "success")
  final bool? success;
  @JsonKey(name: "message")
  final String? message;
  @JsonKey(name: "data")
  final DataModel? data;

  const AboutUsModel({
    this.success,
    this.message,
    this.data,
  });

  factory AboutUsModel.fromJson(Map<String, dynamic> json) => _$AboutUsModelFromJson(json);

  Map<String, dynamic> toJson() => _$AboutUsModelToJson(this);
}

@JsonSerializable()
class DataModel extends DataEntity {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "description_ar")
  final String? descriptionAr;
  @JsonKey(name: "description_en")
  final String? descriptionEn;

  const DataModel({
    this.id,
    this.descriptionAr,
    this.descriptionEn,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) => _$DataModelFromJson(json);

  Map<String, dynamic> toJson() => _$DataModelToJson(this);
}
