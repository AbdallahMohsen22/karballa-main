// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/social_media_links_entity.dart';

part 'social_media_links_model.g.dart';

@JsonSerializable()
class SocialMediaLinksModel extends SocialMediaLinksEntity {
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final LinksModel? links;

  const SocialMediaLinksModel({
    this.success,
    this.message,
    this.links,
  });

  factory SocialMediaLinksModel.fromJson(Map<String, dynamic> json) => _$SocialMediaLinksModelFromJson(json);

  Map<String, dynamic> toJson() => _$SocialMediaLinksModelToJson(this);
}

@JsonSerializable()
class LinksModel extends LinksEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "facebook", includeFromJson: true, includeToJson: false)
  final String? facebook;
  @JsonKey(name: "twitter", includeFromJson: true, includeToJson: false)
  final String? twitter;
  @JsonKey(name: "youtube", includeFromJson: true, includeToJson: false)
  final String? youtube;
  @JsonKey(name: "instagram", includeFromJson: true, includeToJson: false)
  final String? instagram;
  @JsonKey(name: "snapchat", includeFromJson: true, includeToJson: false)
  final String? snapchat;
  @JsonKey(name: "tiktok", includeFromJson: true, includeToJson: false)
  final String? tiktok;
  @JsonKey(name: "pinterest", includeFromJson: true, includeToJson: false)
  final String? pinterest;

  const LinksModel({
    this.id,
    this.facebook,
    this.twitter,
    this.youtube,
    this.instagram,
    this.snapchat,
    this.tiktok,
    this.pinterest,
  });

  factory LinksModel.fromJson(Map<String, dynamic> json) => _$LinksModelFromJson(json);

  Map<String, dynamic> toJson() => _$LinksModelToJson(this);
}
