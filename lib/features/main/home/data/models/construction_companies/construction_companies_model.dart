// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../../../../../core/core.dart';
import '../../../domain/entities/construction_companies_entity.dart';

part 'construction_companies_model.g.dart';

@JsonSerializable()
class ConstructionCompaniesModel extends ConstructionCompaniesEntity {
  @JsonKey(name: "page", includeFromJson: false, includeToJson: true)
  final num? page;
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final CompanyDataModel? data;

  const ConstructionCompaniesModel({
    this.page,
    this.success,
    this.message,
    this.data,
  });

  factory ConstructionCompaniesModel.fromJson(Map<String, dynamic> json) => _$ConstructionCompaniesModelFromJson(json);

  Map<String, dynamic> toJson() => _$ConstructionCompaniesModelToJson(this);
}

@JsonSerializable()
class CompanyDataModel extends CompanyDataEntity {
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final List<CompanyDetailsModel>? companyList;

  const CompanyDataModel({
    this.companyList,
  });

  factory CompanyDataModel.fromJson(Map<String, dynamic> json) => _$CompanyDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$CompanyDataModelToJson(this);
}

@JsonSerializable()
class CompanyDetailsModel extends CompanyDetailsEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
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
  @JsonKey(name: "type", includeFromJson: true, includeToJson: false)
  final String? type;
  @JsonKey(name: "description", includeFromJson: true, includeToJson: false)
  final String? description;
  @JsonKey(name: "reviews_avg_rating", includeFromJson: true, includeToJson: false)
  final String? reviewsAvgRating;
  @JsonKey(name: "reviews", includeFromJson: true, includeToJson: false)
  final List<ReviewsModel>? reviews;

  const CompanyDetailsModel({
    this.id,
    this.name,
    this.phone,
    this.whatsapp,
    this.email,
    this.establishDate,
    this.address,
    this.logo,
    this.type,
    this.description,
    this.reviewsAvgRating,
    this.reviews,
  });

  factory CompanyDetailsModel.fromJson(Map<String, dynamic> json) => _$CompanyDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$CompanyDetailsModelToJson(this);
}