// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_ad_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateAdModel _$CreateAdModelFromJson(Map<String, dynamic> json) =>
    CreateAdModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$CreateAdModelToJson(CreateAdModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'product_type_id': instance.productTypeId,
      if (instance.ownershipTypeId case final value?)
        'ownership_type_id': value,
      'price': instance.price,
      'area': instance.area,
      'region_id': instance.regionId,
      'location': instance.location,
      'phone': instance.phone,
      'owner_id': instance.ownerId,
      'category_id': instance.categoryId,
      'description': instance.description,
      'images': instance.images,
      'video_url': instance.videoUrl,
    };
