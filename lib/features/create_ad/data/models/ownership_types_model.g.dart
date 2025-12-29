// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ownership_types_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OwnershipTypesModel _$OwnershipTypesModelFromJson(Map<String, dynamic> json) =>
    OwnershipTypesModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map(
              (e) => OwnershipTypeDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OwnershipTypesModelToJson(
        OwnershipTypesModel instance) =>
    <String, dynamic>{};

OwnershipTypeDataModel _$OwnershipTypeDataModelFromJson(
        Map<String, dynamic> json) =>
    OwnershipTypeDataModel(
      id: json['id'] as num?,
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$OwnershipTypeDataModelToJson(
        OwnershipTypeDataModel instance) =>
    <String, dynamic>{};
