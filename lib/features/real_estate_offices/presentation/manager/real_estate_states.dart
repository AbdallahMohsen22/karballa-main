part of 'real_estate_cubit.dart';

@freezed
class RealEstateStates with _$RealEstateStates {
  const factory RealEstateStates.initial() = _Initial;
  const factory RealEstateStates.loading() = Loading;
  const factory RealEstateStates.success(final RealEstateOfficesEntity realEstateOffices, final int currentPage, final bool hasReachedMax) = Success;
  const factory RealEstateStates.unitSuccess(final UnitEntity unitEntity, final int currentPage, final bool hasReachedMax) = UnitSuccess;

  const factory RealEstateStates.error(final Failure failure) = Error;
}
