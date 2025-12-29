part of 'regions_cubit.dart';

@freezed
class RegionsStates with _$RegionsStates {
  const factory RegionsStates.initial() = _Initial;
  const factory RegionsStates.loading() = Loading;
  const factory RegionsStates.success(final RegionsEntity regions) = Success;
  const factory RegionsStates.error(final Failure failure) = Error;
}
