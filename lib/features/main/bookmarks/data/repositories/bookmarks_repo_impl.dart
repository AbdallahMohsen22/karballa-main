import 'package:dartz/dartz.dart';




import '../../../../../core/core.dart';
import '../../domain/entities/bookmarks_entity.dart';
import '../../domain/repositories/bookmarks_repo.dart';
import '../models/bookmarks_model.dart';

class BookmarksRepoImpl implements BookmarksRepo {
  final ApiClient _bookmarksService;

  BookmarksRepoImpl({required ApiClient bookmarksService})
      : _bookmarksService = bookmarksService;

  @override
  Future<Either<Failure, BookmarksEntity>> addBookmark(
      BookmarksModel bookmarkModel) async {
    return await executeAndHandleError(
      () => _bookmarksService.addBookmark(
        AppVars.bearerToken,
        bookmarkModel,
      ),
    );
  }

  @override
  Future<Either<Failure, BookmarksEntity>> getBookmarks() async {
    return await executeAndHandleError(
      () => _bookmarksService.getBookmarks(AppVars.bearerToken),
    );
  }

  @override
  Future<Either<Failure, BookmarksEntity>> removeBookmark(
      num bookmarkId) async {
    return await executeAndHandleError(
      () => _bookmarksService.removeBookmark(
        AppVars.bearerToken,
        bookmarkId,
      ),
    );
  }
}
