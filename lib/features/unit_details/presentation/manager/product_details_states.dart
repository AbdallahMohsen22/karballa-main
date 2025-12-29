part of 'product_details_cubit.dart';

@freezed
class ProductDetailsStates with _$ProductDetailsStates {
  const factory ProductDetailsStates.initial() = _Initial;
  const factory ProductDetailsStates.loading() = Loading;
  const factory ProductDetailsStates.success(final ProductDetailsEntity data) = Success;
  const factory ProductDetailsStates.increaseSharesSuccess(final ProductDetailsEntity data) = IncreaseSharesSuccess;
  const factory ProductDetailsStates.error(final Failure failure) = Error;
}
