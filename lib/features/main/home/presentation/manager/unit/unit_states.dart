part of 'unit_cubit.dart';

@freezed
class UnitStates with _$UnitStates {
  const factory UnitStates.initial() = _Initial;
  const factory UnitStates.loading() = Loading;
  const factory UnitStates.paginationLoading() = PaginationLoading;
  const factory UnitStates.paginationError(final Failure failure) = PaginationError;
  const factory UnitStates.success(final UnitEntity units, final int currentPage, {final bool? hasReachedMax}) = Success;
  const factory UnitStates.error(final Failure failure) = Error;
}
