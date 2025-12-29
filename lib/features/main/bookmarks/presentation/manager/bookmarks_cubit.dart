import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geocoding/geocoding.dart';

import '../../../../../core/core.dart';
import '../../data/models/bookmarks_model.dart';
import '../../domain/entities/bookmarks_entity.dart';
import '../../domain/use_cases/add_bookmark_use_case.dart';
import '../../domain/use_cases/get_bookmarks_use_case.dart';
import '../../domain/use_cases/remove_bookmark_use_case.dart';

part 'bookmarks_states.dart';

part 'bookmarks_cubit.freezed.dart';

class BookmarksCubit extends Cubit<BookmarksStates> {
  BookmarksCubit({
    required AddBookmarkUseCase addBookmarkUseCase,
    required RemoveBookmarkUseCase removeBookmarkUseCase,
    required GetBookmarksUseCase getBookmarksUseCase,
  })  : _addBookmarkUseCase = addBookmarkUseCase,
        _removeBookmarkUseCase = removeBookmarkUseCase,
        _getBookmarksUseCase = getBookmarksUseCase,
        super(const BookmarksStates.initial());

  static BookmarksCubit get(BuildContext context) =>
      BlocProvider.of<BookmarksCubit>(context);

  final AddBookmarkUseCase _addBookmarkUseCase;

  Future<void> addBookmark(BookmarksModel bookmarksModel) async {
    emit(const BookmarksStates.loading());

    final result = await _addBookmarkUseCase(bookmarksModel);

    result.fold(
      (l) => emit(BookmarksStates.error(l)),
      (r) => emit(BookmarksStates.addBookmarkSuccess(r)),
    );
  }

  final RemoveBookmarkUseCase _removeBookmarkUseCase;

  Future<void> removeBookmark(num bookmarkId) async {
    emit(const BookmarksStates.loading());

    final result = await _removeBookmarkUseCase(bookmarkId);

    result.fold(
      (l) => emit(BookmarksStates.error(l)),
      (r) => emit(BookmarksStates.removeBookmarkSuccess(r)),
    );
  }

  final GetBookmarksUseCase _getBookmarksUseCase;

  Future<void> getBookmarks() async {
    emit(const BookmarksStates.loading());

    final result = await _getBookmarksUseCase();

    result.fold(
      (l) => emit(BookmarksStates.error(l)),
      (r) => emit(BookmarksStates.getBookmarkSuccess(r)),
    );
  }

  String address = "";

  Future<String> getAddressFromLatLng(double latitude, double longitude) async {
    try {
      // Retrieve placemarks from latitude and longitude
      final List<Placemark> placemarks =
      await placemarkFromCoordinates(latitude, longitude);

      // Get the first placemark (usually the most relevant one)
      final Placemark place = placemarks[0];

      // Format the address
      address =
      '${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}';

      logI('Address: $address');
      return address;
    } catch (e) {
      logE('Error: $e');
      return address;
    }
  }
}
