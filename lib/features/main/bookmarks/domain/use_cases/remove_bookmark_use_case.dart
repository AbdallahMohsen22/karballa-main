import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/bookmarks_entity.dart';
import '../repositories/bookmarks_repo.dart';

class RemoveBookmarkUseCase {
  final BookmarksRepo _bookmarksRepo;

  RemoveBookmarkUseCase({required BookmarksRepo bookmarksRepo}) : _bookmarksRepo = bookmarksRepo;

  Future<Either<Failure, BookmarksEntity>> call(num bookmarkId) async => await _bookmarksRepo.removeBookmark(bookmarkId);

}