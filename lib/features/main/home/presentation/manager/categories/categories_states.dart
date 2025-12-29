part of 'categories_cubit.dart';

@freezed
class CategoriesStates with _$CategoriesStates {
  const factory CategoriesStates.initial() = _Initial;
  const factory CategoriesStates.loading() = Loading;
  const factory CategoriesStates.success(final CategoriesEntity categories, final int currentPage, final bool hasReachedMax) = Success;
  const factory CategoriesStates.error(final Failure failure) = Error;
}
