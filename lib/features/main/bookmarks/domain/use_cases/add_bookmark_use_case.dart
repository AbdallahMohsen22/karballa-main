import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../../data/models/bookmarks_model.dart';
import '../entities/bookmarks_entity.dart';
import '../repositories/bookmarks_repo.dart';

class AddBookmarkUseCase {
  final BookmarksRepo _bookmarksRepo;

  AddBookmarkUseCase({required BookmarksRepo bookmarksRepo})
      : _bookmarksRepo = bookmarksRepo;

  Future<Either<Failure, BookmarksEntity>> call(
          BookmarksModel bookmarkModel) async =>
      await _bookmarksRepo.addBookmark(bookmarkModel);
}
