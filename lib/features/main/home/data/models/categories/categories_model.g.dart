// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categories_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoriesModel _$CategoriesModelFromJson(Map<String, dynamic> json) =>
    CategoriesModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : DataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CategoriesModelToJson(CategoriesModel instance) =>
    <String, dynamic>{
      'page': instance.page,
    };

DataModel _$DataModelFromJson(Map<String, dynamic> json) => DataModel(
      categoryList: (json['data'] as List<dynamic>?)
          ?.map((e) => CategoryDetailsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DataModelToJson(DataModel instance) =>
    <String, dynamic>{};

CategoryDetailsModel _$CategoryDetailsModelFromJson(
        Map<String, dynamic> json) =>
    CategoryDetailsModel(
      id: json['id'] as num?,
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      image: json['image'] as String?,
      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,
    );

Map<String, dynamic> _$CategoryDetailsModelToJson(
        CategoryDetailsModel instance) =>
    <String, dynamic>{};
