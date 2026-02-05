// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'residential_complexes_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResidentialComplexesModel _$ResidentialComplexesModelFromJson(
        Map<String, dynamic> json) =>
    ResidentialComplexesModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ResidentialComplexesDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResidentialComplexesModelToJson(
        ResidentialComplexesModel instance) =>
    <String, dynamic>{
      'page': instance.page,
    };

ResidentialComplexesDataModel _$ResidentialComplexesDataModelFromJson(
        Map<String, dynamic> json) =>
    ResidentialComplexesDataModel(
      officesList: (json['data'] as List<dynamic>?)
          ?.map((e) => ResidentialComplexesDetailsModel.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResidentialComplexesDataModelToJson(
        ResidentialComplexesDataModel instance) =>
    <String, dynamic>{};

ResidentialComplexesDetailsModel _$ResidentialComplexesDetailsModelFromJson(
        Map<String, dynamic> json) =>
    ResidentialComplexesDetailsModel(
      id: json['id'] as num?,
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      userName: json['user_name'] as String?,
      shortDescriptionAr: json['short_description_ar'] as String?,
      shortDescriptionEn: json['short_description_en'] as String?,
      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,
      whatsappNumber: json['whatsapp_number'] as String?,
      image: json['image'] as String?,
      publisherName: json['publisher_name'] as String?,
      publisherAvatar: json['publisher_avatar'] as String?,
      createdAt: json['created_at'] as String?,
      buildingImages: (json['building_images'] as List<dynamic>?)
          ?.map((e) => BuildingImagesModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      posts: (json['posts'] as List<dynamic>?)
          ?.map((e) => PostModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      videoUrl: json['video_url'] as String?,
      location: json['location'] == null
          ? null
          : LocationModel.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResidentialComplexesDetailsModelToJson(
        ResidentialComplexesDetailsModel instance) =>
    <String, dynamic>{};

BuildingImagesModel _$BuildingImagesModelFromJson(Map<String, dynamic> json) =>
    BuildingImagesModel(
      id: json['id'] as num?,
      residentialComplexId: (json['residential_complex_id'] as num?)?.toInt(),
      image: json['image'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$BuildingImagesModelToJson(
        BuildingImagesModel instance) =>
    <String, dynamic>{};

PostModel _$PostModelFromJson(Map<String, dynamic> json) => PostModel(
      id: json['id'] as num?,
      residentialComplexId: (json['residential_complex_id'] as num?)?.toInt(),
      image: json['image'] as String?,
      createdAt: json['created_at'] as String?,
      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,
      shareNumber: (json['share_number'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PostModelToJson(PostModel instance) =>
    <String, dynamic>{};
