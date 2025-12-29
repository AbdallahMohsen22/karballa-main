//ignore_for_file: annotate_overrides, overridden_fields

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/ownership_types_entity.dart';

part 'ownership_types_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class OwnershipTypesModel extends OwnershipTypesEntity {
  @JsonKey(includeToJson: false)
  final bool? success;
  @JsonKey(includeToJson: false)
  final String? message;
  @JsonKey(includeToJson: false)
  final List<OwnershipTypeDataModel>? data;

  const OwnershipTypesModel({
    this.success,
    this.message,
    this.data,
  });

  factory OwnershipTypesModel.fromJson(Map<String, dynamic> json) => _$OwnershipTypesModelFromJson(json);

  Map<String, dynamic> toJson() => _$OwnershipTypesModelToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake)
class OwnershipTypeDataModel extends OwnershipTypeDataEntity {
  @JsonKey(includeToJson: false)
  final num? id;
  @JsonKey(includeToJson: false)
  final String? nameAr;
  @JsonKey(includeToJson: false)
  final String? nameEn;
  @JsonKey(includeToJson: false)
  final DateTime? createdAt;
  @JsonKey(includeToJson: false)
  final DateTime? updatedAt;

  const OwnershipTypeDataModel({
    this.id,
    this.nameAr,
    this.nameEn,
    this.createdAt,
    this.updatedAt,
  });

  factory OwnershipTypeDataModel.fromJson(Map<String, dynamic> json) => _$OwnershipTypeDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$OwnershipTypeDataModelToJson(this);
}
