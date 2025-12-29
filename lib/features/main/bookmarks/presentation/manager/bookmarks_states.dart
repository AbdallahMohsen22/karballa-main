part of 'bookmarks_cubit.dart';

@freezed
class BookmarksStates with _$BookmarksStates {
  const factory BookmarksStates.initial() = _Initial;
  const factory BookmarksStates.loading() = Loading;
  const factory BookmarksStates.addBookmarkSuccess(final BookmarksEntity bookmarks) = AddBookmarkSuccess;
  const factory BookmarksStates.removeBookmarkSuccess(final BookmarksEntity bookmarks) = RemoveBookmarkSuccess;
  const factory BookmarksStates.getBookmarkSuccess(final BookmarksEntity bookmarks) = GetBookmarkSuccess;
  const factory BookmarksStates.error(final Failure failure) = Error;
}
