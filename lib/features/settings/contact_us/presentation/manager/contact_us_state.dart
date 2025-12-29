part of 'contact_us_cubit.dart';

@freezed
class ContactUsStates with _$ContactUsStates {
  const factory ContactUsStates.initial() = _Initial;
  const factory ContactUsStates.loading() = Loading;
  const factory ContactUsStates.success(final ContactUsEntity contactData) = Success;
  const factory ContactUsStates.error(final Failure failure) = Error;
}
