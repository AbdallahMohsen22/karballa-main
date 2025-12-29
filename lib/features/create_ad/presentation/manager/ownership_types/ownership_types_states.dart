part of 'ownership_types_cubit.dart';

@freezed
class OwnershipTypesStates with _$OwnershipTypesStates {
  const factory OwnershipTypesStates.initial() = _Initial;
  const factory OwnershipTypesStates.loading() = Loading;
  const factory OwnershipTypesStates.success(final OwnershipTypesEntity ownershipTypes) = Success;
  const factory OwnershipTypesStates.error(final Failure failure) = Error;
}
