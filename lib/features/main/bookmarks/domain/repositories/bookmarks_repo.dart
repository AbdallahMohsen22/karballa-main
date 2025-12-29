import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/bookmarks_model.dart';
import '../entities/bookmarks_entity.dart';

abstract class BookmarksRepo {
  Future<Either<Failure, BookmarksEntity>> addBookmark(BookmarksModel bookmarkModel);
  Future<Either<Failure, BookmarksEntity>> removeBookmark(num bookmarkId);
  Future<Either<Failure, BookmarksEntity>> getBookmarks();
}