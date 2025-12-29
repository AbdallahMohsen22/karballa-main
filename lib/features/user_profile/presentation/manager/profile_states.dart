part of 'profile_cubit.dart';

@freezed
class ProfileStates with _$ProfileStates {
  const factory ProfileStates.initial() = _Initial;
  const factory ProfileStates.loading() = Loading;
  const factory ProfileStates.success(final ProfileEntity profile) = Success;
  const factory ProfileStates.error(final Failure failure) = Error;
}
