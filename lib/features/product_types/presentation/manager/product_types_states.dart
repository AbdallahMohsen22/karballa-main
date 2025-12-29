part of 'product_types_cubit.dart';

@freezed
class ProductTypesStates with _$ProductTypesStates {
  const factory ProductTypesStates.initial() = _Initial;
  const factory ProductTypesStates.loading() = Loading;
  const factory ProductTypesStates.success(final UnitEntity units, final int currentPage, {final bool? hasReachedMax}) = Success;
  const factory ProductTypesStates.error(final Failure failure) = Error;
}
