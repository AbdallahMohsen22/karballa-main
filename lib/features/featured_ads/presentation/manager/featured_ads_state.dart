part of 'featured_ads_cubit.dart';

@freezed
class FeaturedAdsStates with _$FeaturedAdsStates {
  const factory FeaturedAdsStates.initial() = _Initial;
  const factory FeaturedAdsStates.loading() = Loading;
  const factory FeaturedAdsStates.success(final UnitEntity units, final int currentPage, {final bool? hasReachedMax}) = Success;
  const factory FeaturedAdsStates.error(final Failure failure) = Error;
}
