// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'real_estate_offices_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RealEstateOfficesModel _$RealEstateOfficesModelFromJson(
        Map<String, dynamic> json) =>
    RealEstateOfficesModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : RealEstateOfficesDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RealEstateOfficesModelToJson(
        RealEstateOfficesModel instance) =>
    <String, dynamic>{
      'page': instance.page,
    };

RealEstateOfficesDataModel _$RealEstateOfficesDataModelFromJson(
        Map<String, dynamic> json) =>
    RealEstateOfficesDataModel(
      officesList: (json['data'] as List<dynamic>?)
          ?.map((e) =>
              RealEstateOfficeDetailsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RealEstateOfficesDataModelToJson(
        RealEstateOfficesDataModel instance) =>
    <String, dynamic>{};

RealEstateOfficeDetailsModel _$RealEstateOfficeDetailsModelFromJson(
        Map<String, dynamic> json) =>
    RealEstateOfficeDetailsModel(
      id: json['id'] as num?,
      role: json['role'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      officeName: json['office_name'] as String?,
      avatar: json['avatar'] as String?,
      phone: json['phone'] as String?,
      address: json['address'] as String?,
      status: json['status'] as num?,
    );

Map<String, dynamic> _$RealEstateOfficeDetailsModelToJson(
        RealEstateOfficeDetailsModel instance) =>
    <String, dynamic>{};
