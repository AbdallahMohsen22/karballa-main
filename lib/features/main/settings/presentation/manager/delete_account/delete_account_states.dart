part of 'delete_account_cubit.dart';

@freezed
class DeleteAccountStates with _$DeleteAccountStates {
  const factory DeleteAccountStates.initial() = _Initial;
  const factory DeleteAccountStates.loading() = Loading;
  const factory DeleteAccountStates.success(final DeleteAccountEntity deleteAccountResponse) = Success;
  const factory DeleteAccountStates.error( final Failure failure) = Error;
}
