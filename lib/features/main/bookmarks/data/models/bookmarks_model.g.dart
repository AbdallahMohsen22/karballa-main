// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmarks_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookmarksModel _$BookmarksModelFromJson(Map<String, dynamic> json) =>
    BookmarksModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : DataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BookmarksModelToJson(BookmarksModel instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
    };

DataModel _$DataModelFromJson(Map<String, dynamic> json) => DataModel(
      bookmarks: (json['data'] as List<dynamic>?)
          ?.map((e) => BookmarkDetailsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DataModelToJson(DataModel instance) =>
    <String, dynamic>{};

BookmarkDetailsModel _$BookmarkDetailsModelFromJson(
        Map<String, dynamic> json) =>
    BookmarkDetailsModel(
      id: json['id'] as num?,
      productId: json['product_id'] as num?,
      userId: json['user_id'] as num?,
      unit: json['product'] == null
          ? null
          : UnitDetailsModel.fromJson(json['product'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BookmarkDetailsModelToJson(
        BookmarkDetailsModel instance) =>
    <String, dynamic>{};
