// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'construction_companies_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConstructionCompaniesModel _$ConstructionCompaniesModelFromJson(
        Map<String, dynamic> json) =>
    ConstructionCompaniesModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : CompanyDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ConstructionCompaniesModelToJson(
        ConstructionCompaniesModel instance) =>
    <String, dynamic>{
      'page': instance.page,
    };

CompanyDataModel _$CompanyDataModelFromJson(Map<String, dynamic> json) =>
    CompanyDataModel(
      companyList: (json['data'] as List<dynamic>?)
          ?.map((e) => CompanyDetailsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CompanyDataModelToJson(CompanyDataModel instance) =>
    <String, dynamic>{};

CompanyDetailsModel _$CompanyDetailsModelFromJson(Map<String, dynamic> json) =>
    CompanyDetailsModel(
      id: json['id'] as num?,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      whatsapp: json['whatsapp'] as String?,
      email: json['email'] as String?,
      establishDate: json['staplish_date'] == null
          ? null
          : DateTime.parse(json['staplish_date'] as String),
      address: json['address'] as String?,
      logo: json['logo'] as String?,
      type: json['type'] as String?,
      description: json['description'] as String?,
      reviewsAvgRating: json['reviews_avg_rating'] as String?,
      reviews: (json['reviews'] as List<dynamic>?)
          ?.map((e) => ReviewsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CompanyDetailsModelToJson(
        CompanyDetailsModel instance) =>
    <String, dynamic>{};
