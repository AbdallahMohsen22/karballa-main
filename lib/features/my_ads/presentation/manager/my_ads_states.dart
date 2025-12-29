part of 'my_ads_cubit.dart';

@freezed
class MyAdsStates with _$MyAdsStates {
  const factory MyAdsStates.initial() = _Initial;
  const factory MyAdsStates.loading() = Loading;
  const factory MyAdsStates.getSuccess(final MyAdsEntity myAds) = GetSuccess;
  const factory MyAdsStates.changeStatusSuccess(final StatusEntity status) = StatusSuccess;
  const factory MyAdsStates.deleteSuccess(final DeleteMyAdEntity myAds) = DeleteSuccess;
  const factory MyAdsStates.error(final Failure failure) = Error;
}
