import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/bookmarks_entity.dart';
import '../repositories/bookmarks_repo.dart';

class GetBookmarksUseCase {
  final BookmarksRepo _bookmarksRepo;

  GetBookmarksUseCase({required BookmarksRepo bookmarksRepo}) : _bookmarksRepo = bookmarksRepo;

  Future<Either<Failure, BookmarksEntity>> call() async => await _bookmarksRepo.getBookmarks();

}