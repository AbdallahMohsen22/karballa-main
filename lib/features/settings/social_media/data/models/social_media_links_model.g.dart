// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_media_links_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialMediaLinksModel _$SocialMediaLinksModelFromJson(
        Map<String, dynamic> json) =>
    SocialMediaLinksModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      links: json['data'] == null
          ? null
          : LinksModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SocialMediaLinksModelToJson(
        SocialMediaLinksModel instance) =>
    <String, dynamic>{};

LinksModel _$LinksModelFromJson(Map<String, dynamic> json) => LinksModel(
      id: json['id'] as num?,
      facebook: json['facebook'] as String?,
      twitter: json['twitter'] as String?,
      youtube: json['youtube'] as String?,
      instagram: json['instagram'] as String?,
      snapchat: json['snapchat'] as String?,
      tiktok: json['tiktok'] as String?,
      pinterest: json['pinterest'] as String?,
    );

Map<String, dynamic> _$LinksModelToJson(LinksModel instance) =>
    <String, dynamic>{};
