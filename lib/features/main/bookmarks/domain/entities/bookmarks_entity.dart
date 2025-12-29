import 'package:equatable/equatable.dart';

import '../../../../../core/core.dart';

class BookmarksEntity extends Equatable {
  final num? productId;
  final bool? success;
  final String? message;
  final DataEntity? data;

  const BookmarksEntity({
    this.productId,
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props =>
      [
        productId,
        success,
        message,
        data,
      ];
}

class DataEntity extends Equatable {
  final List<BookmarkDetailsEntity>? bookmarks;

  const DataEntity({
    this.bookmarks,
  });

  @override
  List<Object?> get props => [bookmarks];
}

class BookmarkDetailsEntity extends Equatable {
  final num? id;
  final num? productId;
  final num? userId;
  final UnitDetailsEntity? unit;

  const BookmarkDetailsEntity({
    this.id,
    this.productId,
    this.userId,
    this.unit,
  });

  @override
  List<Object?> get props => [id, productId, userId, unit,];
}
