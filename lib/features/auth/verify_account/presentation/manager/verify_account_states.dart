part of 'verify_account_cubit.dart';

@freezed
class VerifyAccountStates with _$VerifyAccountStates {
  const factory VerifyAccountStates.initial() = _Initial;
  const factory VerifyAccountStates.loading() = Loading;
  const factory VerifyAccountStates.success(final VerifyAccountEntity verifyAccountEntity) = Success;
  const factory VerifyAccountStates.resendCodeLoading() = ResendCodeLoading;
  const factory VerifyAccountStates.resendCode(final VerifyAccountEntity verifyAccountEntity) = ResendCode;
  const factory VerifyAccountStates.error(final Failure failure) = Error;

}
