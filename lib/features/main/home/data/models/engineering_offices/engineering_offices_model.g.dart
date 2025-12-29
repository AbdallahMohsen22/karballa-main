// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'engineering_offices_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EngineeringOfficesModel _$EngineeringOfficesModelFromJson(
        Map<String, dynamic> json) =>
    EngineeringOfficesModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : EngineeringOfficesDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EngineeringOfficesModelToJson(
        EngineeringOfficesModel instance) =>
    <String, dynamic>{
      'page': instance.page,
    };

EngineeringOfficesDataModel _$EngineeringOfficesDataModelFromJson(
        Map<String, dynamic> json) =>
    EngineeringOfficesDataModel(
      officeList: (json['data'] as List<dynamic>?)
          ?.map((e) => OfficeDetailsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EngineeringOfficesDataModelToJson(
        EngineeringOfficesDataModel instance) =>
    <String, dynamic>{};

OfficeDetailsModel _$OfficeDetailsModelFromJson(Map<String, dynamic> json) =>
    OfficeDetailsModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      whatsapp: json['whatsapp'] as String?,
      email: json['email'] as String?,
      establishDate: json['staplish_date'] == null
          ? null
          : DateTime.parse(json['staplish_date'] as String),
      address: json['address'] as String?,
      logo: json['logo'] as String?,
      description: json['description'] as String?,
      reviewsAvgRating: json['reviews_avg_rating'] as String?,
      reviews: (json['reviews'] as List<dynamic>?)
          ?.map((e) => ReviewsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OfficeDetailsModelToJson(OfficeDetailsModel instance) =>
    <String, dynamic>{};
