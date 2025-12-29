part of 'product_rent_types_cubit.dart';

@freezed
class ProductRentTypesStates with _$ProductRentTypesStates {
  const factory ProductRentTypesStates.initial() = _Initial;
  const factory ProductRentTypesStates.loading() = Loading;
  const factory ProductRentTypesStates.success(final ProductTypesEntity productTypes) = Success;
  const factory ProductRentTypesStates.error(final Failure failure) = Error;
}
