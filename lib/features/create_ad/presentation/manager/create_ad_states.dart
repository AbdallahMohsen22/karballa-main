part of 'create_ad_cubit.dart';

@freezed
class CreateAdStates with _$CreateAdStates {
  const factory CreateAdStates.initial() = _Initial;

  const factory CreateAdStates.loading() = Loading;

  const factory CreateAdStates.success(final CreateAdEntity createAd) = Success;

  const factory CreateAdStates.error(final Failure failure) = Error;

  const factory CreateAdStates.locationLoading() = LocationLoading;

  const factory CreateAdStates.locationLoaded({final LatLng? currentLocation}) = LocationLoaded;
}
