//ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../../../../../core/core.dart';
import '../../../domain/entities/engineering_offices_entity.dart';

part 'engineering_offices_model.g.dart';

@JsonSerializable()
class EngineeringOfficesModel extends EngineeringOfficesEntity {
  @JsonKey(name: "page", includeFromJson: false, includeToJson: true)
  final num? page;
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final EngineeringOfficesDataModel? data;

  const EngineeringOfficesModel({
    this.page,
    this.success,
    this.message,
    this.data,
  });

  factory EngineeringOfficesModel.fromJson(Map<String, dynamic> json) => _$EngineeringOfficesModelFromJson(json);

  Map<String, dynamic> toJson() => _$EngineeringOfficesModelToJson(this);
}

@JsonSerializable()
class EngineeringOfficesDataModel extends EngineeringOfficesDataEntity {
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final List<OfficeDetailsModel>? officeList;

  const EngineeringOfficesDataModel({
    this.officeList,
  });

  factory EngineeringOfficesDataModel.fromJson(Map<String, dynamic> json) => _$EngineeringOfficesDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$EngineeringOfficesDataModelToJson(this);
}

@JsonSerializable()
class OfficeDetailsModel extends OfficeDetailsEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final int? id;
  @JsonKey(name: "name", includeFromJson: true, includeToJson: false)
  final String? name;
  @JsonKey(name: "phone", includeFromJson: true, includeToJson: false)
  final String? phone;
  @JsonKey(name: "whatsapp", includeFromJson: true, includeToJson: false)
  final String? whatsapp;
  @JsonKey(name: "email", includeFromJson: true, includeToJson: false)
  final String? email;
  @JsonKey(name: "staplish_date", includeFromJson: true, includeToJson: false)
  final DateTime? establishDate;
  @JsonKey(name: "address", includeFromJson: true, includeToJson: false)
  final String? address;
  @JsonKey(name: "logo", includeFromJson: true, includeToJson: false)
  final String? logo;
  @JsonKey(name: "description", includeFromJson: true, includeToJson: false)
  final String? description;
  @JsonKey(name: "reviews_avg_rating", includeFromJson: true, includeToJson: false)
  final String? reviewsAvgRating;
  @JsonKey(name: "reviews", includeFromJson: true, includeToJson: false)
  final List<ReviewsModel>? reviews;

  const OfficeDetailsModel({
    this.id,
    this.name,
    this.phone,
    this.whatsapp,
    this.email,
    this.establishDate,
    this.address,
    this.logo,
    this.description,
    this.reviewsAvgRating,
    this.reviews,
  });

  factory OfficeDetailsModel.fromJson(Map<String, dynamic> json) => _$OfficeDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$OfficeDetailsModelToJson(this);
}