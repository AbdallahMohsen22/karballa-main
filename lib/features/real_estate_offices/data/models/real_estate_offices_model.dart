//ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/real_estate_offices_entity.dart';

part 'real_estate_offices_model.g.dart';

@JsonSerializable()
class RealEstateOfficesModel extends RealEstateOfficesEntity {
  @JsonKey(name: "page", includeFromJson: false, includeToJson: true)
  final num? page;
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final RealEstateOfficesDataModel? data;

  const RealEstateOfficesModel({
    this.page,
    this.success,
    this.message,
    this.data,
  });

  factory RealEstateOfficesModel.fromJson(Map<String, dynamic> json) => _$RealEstateOfficesModelFromJson(json);

  Map<String, dynamic> toJson() => _$RealEstateOfficesModelToJson(this);
}

@JsonSerializable()
class RealEstateOfficesDataModel extends RealEstateOfficesDataEntity {
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final List<RealEstateOfficeDetailsModel>? officesList;

  const RealEstateOfficesDataModel({
    this.officesList,
  });

  factory RealEstateOfficesDataModel.fromJson(Map<String, dynamic> json) => _$RealEstateOfficesDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$RealEstateOfficesDataModelToJson(this);
}

@JsonSerializable()
class RealEstateOfficeDetailsModel extends RealEstateOfficeDetailsEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "role", includeFromJson: true, includeToJson: false)
  final String? role;
  @JsonKey(name: "first_name", includeFromJson: true, includeToJson: false)
  final String? firstName;
  @JsonKey(name: "last_name", includeFromJson: true, includeToJson: false)
  final String? lastName;
  @JsonKey(name: "office_name", includeFromJson: true, includeToJson: false)
  final String? officeName;
  @JsonKey(name: "avatar", includeFromJson: true, includeToJson: false)
  final String? avatar;
  @JsonKey(name: "phone", includeFromJson: true, includeToJson: false)
  final String? phone;
  @JsonKey(name: "address", includeFromJson: true, includeToJson: false)
  final String? address;
  @JsonKey(name: "status", includeFromJson: true, includeToJson: false)
  final num? status;

  const RealEstateOfficeDetailsModel({
    this.id,
    this.role,
    this.firstName,
    this.lastName,
    this.officeName,
    this.avatar,
    this.phone,
    this.address,
    this.status,
  });

  factory RealEstateOfficeDetailsModel.fromJson(Map<String, dynamic> json) => _$RealEstateOfficeDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$RealEstateOfficeDetailsModelToJson(this);
}