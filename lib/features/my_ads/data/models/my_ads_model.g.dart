// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_ads_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyAdsModel _$MyAdsModelFromJson(Map<String, dynamic> json) => MyAdsModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : MyAdsDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MyAdsModelToJson(MyAdsModel instance) =>
    <String, dynamic>{};

MyAdsDataModel _$MyAdsDataModelFromJson(Map<String, dynamic> json) =>
    MyAdsDataModel(
      myAdsList: (json['data'] as List<dynamic>?)
          ?.map((e) => MyAdDetailsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MyAdsDataModelToJson(MyAdsDataModel instance) =>
    <String, dynamic>{};

MyAdDetailsModel _$MyAdDetailsModelFromJson(Map<String, dynamic> json) =>
    MyAdDetailsModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      productTypeId: (json['product_type_id'] as num?)?.toInt(),
      ownershipTypeId: (json['ownership_type_id'] as num?)?.toInt(),
      price: json['price'] as String?,
      area: (json['area'] as num?)?.toInt(),
      region: json['region_id'] as num?,
      location: json['location'] == null
          ? null
          : MyAdLocationModel.fromJson(
              json['location'] as Map<String, dynamic>),
      phone: json['phone'] as String?,
      status: (json['status'] as num?)?.toInt(),
      statusByAdmin: json['status_by_admin'] as String?,
      isDistinct: (json['is_distinct'] as num?)?.toInt(),
      videoUrl: json['video_url'] as String?,
      ownerId: (json['owner_id'] as num?)?.toInt(),
      categoryId: (json['category_id'] as num?)?.toInt(),
      description: json['description'] as String?,
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      isFavorite: json['is_favorite'] as bool?,
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => ImageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MyAdDetailsModelToJson(MyAdDetailsModel instance) =>
    <String, dynamic>{};

MyAdLocationModel _$MyAdLocationModelFromJson(Map<String, dynamic> json) =>
    MyAdLocationModel(
      lat: json['lat'] as String?,
      long: json['long'] as String?,
    );

Map<String, dynamic> _$MyAdLocationModelToJson(MyAdLocationModel instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'long': instance.long,
    };
