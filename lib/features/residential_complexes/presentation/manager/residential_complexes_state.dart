part of 'residential_complexes_cubit.dart';

@freezed
class ResidentialComplexesState with _$ResidentialComplexesState {
  const factory ResidentialComplexesState.initial() = _Initial;
  const factory ResidentialComplexesState.loading() = Loading;
  const factory ResidentialComplexesState.success(final ResidentialComplexesEntity residentialComplexes, final int currentPage, final bool hasReachedMax) = Success;

  const factory ResidentialComplexesState.error(final Failure failure) = Error;
}
