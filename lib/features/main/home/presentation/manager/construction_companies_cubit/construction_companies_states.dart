part of 'construction_companies_cubit.dart';

@freezed
class ConstructionCompaniesStates with _$ConstructionCompaniesStates {
  const factory ConstructionCompaniesStates.initial() = _Initial;
  const factory ConstructionCompaniesStates.loading() = Loading;
  const factory ConstructionCompaniesStates.success(final ConstructionCompaniesEntity constructionCompanies, final int currentPage, final bool hasReachedMax) = Success;
  const factory ConstructionCompaniesStates.error(final Failure failure) = Error;
}
