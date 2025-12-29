part of 'login_cubit.dart';

@freezed
class LoginStates with _$LoginStates{
  const factory LoginStates.initial() = _Initial;
  const factory LoginStates.loading() = Loading;
  const factory LoginStates.success(final LoginEntity loginCredentials) = Success;
  const factory LoginStates.tokenUpdateSuccess(final FcmEntity fcmToken) = TokenUpdateSuccess;
  const factory LoginStates.error(final Failure failure) = Error;
}
