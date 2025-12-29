// ignore_for_file: annotate_overrides, overridden_fields

import 'package:json_annotation/json_annotation.dart';

import '../../../../../core/core.dart';
import '../../domain/entities/bookmarks_entity.dart';

part 'bookmarks_model.g.dart';

@JsonSerializable()
class BookmarksModel extends BookmarksEntity {
  @JsonKey(name: "product_id", includeFromJson: false, includeToJson: true)
  final num? productId;
  @JsonKey(name: "success", includeFromJson: true, includeToJson: false)
  final bool? success;
  @JsonKey(name: "message", includeFromJson: true, includeToJson: false)
  final String? message;
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final DataModel? data;

  const BookmarksModel({
    this.productId,
    this.success,
    this.message,
    this.data,
  });

  factory BookmarksModel.fromJson(Map<String, dynamic> json) =>
      _$BookmarksModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookmarksModelToJson(this);
}

@JsonSerializable()
class DataModel extends DataEntity {
  @JsonKey(name: "data", includeFromJson: true, includeToJson: false)
  final List<BookmarkDetailsModel>? bookmarks;

  const DataModel({
    this.bookmarks,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) =>
      _$DataModelFromJson(json);

  Map<String, dynamic> toJson() => _$DataModelToJson(this);
}

@JsonSerializable()
class BookmarkDetailsModel extends BookmarkDetailsEntity {
  @JsonKey(name: "id", includeFromJson: true, includeToJson: false)
  final num? id;
  @JsonKey(name: "product_id", includeFromJson: true, includeToJson: false)
  final num? productId;
  @JsonKey(name: "user_id", includeFromJson: true, includeToJson: false)
  final num? userId;
  @JsonKey(name: "product", includeFromJson: true, includeToJson: false)
  final UnitDetailsModel? unit;

  const BookmarkDetailsModel({
    this.id,
    this.productId,
    this.userId,
    this.unit,
  });

  factory BookmarkDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$BookmarkDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookmarkDetailsModelToJson(this);
}
