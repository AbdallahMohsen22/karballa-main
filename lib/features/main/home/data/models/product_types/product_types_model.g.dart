// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_types_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductTypesModel _$ProductTypesModelFromJson(Map<String, dynamic> json) =>
    ProductTypesModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ProductTypeDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductTypesModelToJson(ProductTypesModel instance) =>
    <String, dynamic>{};

ProductTypeDataModel _$ProductTypeDataModelFromJson(
        Map<String, dynamic> json) =>
    ProductTypeDataModel(
      id: (json['id'] as num?)?.toInt(),
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$ProductTypeDataModelToJson(
        ProductTypeDataModel instance) =>
    <String, dynamic>{};
