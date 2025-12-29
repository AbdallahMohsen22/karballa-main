part of 'engineering_offices_cubit.dart';

@freezed
class EngineeringOfficesStates with _$EngineeringOfficesStates {
  const factory EngineeringOfficesStates.initial() = _Initial;
  const factory EngineeringOfficesStates.loading() = Loading;
  const factory EngineeringOfficesStates.success(final EngineeringOfficesEntity engineeringOffices, final int currentPage, final bool hasReachedMax) = Success;
  const factory EngineeringOfficesStates.error(final Failure failure) = Error;
}
