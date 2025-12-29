// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchModel _$SearchModelFromJson(Map<String, dynamic> json) => SearchModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : SearchDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SearchModelToJson(SearchModel instance) =>
    <String, dynamic>{
      'categoryName': instance.categoryName,
    };

SearchDataModel _$SearchDataModelFromJson(Map<String, dynamic> json) =>
    SearchDataModel(
      myAdsList: (json['data'] as List<dynamic>?)
          ?.map((e) =>
              SearchPropertyDetailsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SearchDataModelToJson(SearchDataModel instance) =>
    <String, dynamic>{};

SearchPropertyDetailsModel _$SearchPropertyDetailsModelFromJson(
        Map<String, dynamic> json) =>
    SearchPropertyDetailsModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      type: json['type'] as String?,
      price: json['price'] as String?,
      area: (json['area'] as num?)?.toInt(),
      regionId: json['region_id'] as num?,
      location: json['location'] == null
          ? null
          : SearchPropertyLocationModel.fromJson(
              json['location'] as Map<String, dynamic>),
      phone: json['phone'] as String?,
      status: (json['status'] as num?)?.toInt(),
      ownerId: (json['owner_id'] as num?)?.toInt(),
      categoryId: (json['category_id'] as num?)?.toInt(),
      description: json['description'] as String?,
      isFavorite: json['is_favorite'] as bool?,
    );

Map<String, dynamic> _$SearchPropertyDetailsModelToJson(
        SearchPropertyDetailsModel instance) =>
    <String, dynamic>{};

SearchPropertyLocationModel _$SearchPropertyLocationModelFromJson(
        Map<String, dynamic> json) =>
    SearchPropertyLocationModel(
      lat: json['lat'] as String?,
      long: json['long'] as String?,
    );

Map<String, dynamic> _$SearchPropertyLocationModelToJson(
        SearchPropertyLocationModel instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'long': instance.long,
    };
