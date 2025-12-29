part of 'social_media_cubit.dart';

@freezed
class SocialMediaStates with _$SocialMediaStates {
  const factory SocialMediaStates.initial() = _Initial;
  const factory SocialMediaStates.loading() = Loading;
  const factory SocialMediaStates.success(final SocialMediaLinksEntity socialMediaLinks) = Success;
  const factory SocialMediaStates.error(final Failure failure) = Error;
}
