import 'package:karballa/features/settings/social_media/domain/entities/social_media_links_entity.dart';

class AppVars {
  AppVars._();

  static String? fcmToken = "";
  static String? userToken = "";
  static String get bearerToken => "Bearer $userToken";
  static SocialMediaLinksEntity socialMediaLinks =
      const SocialMediaLinksEntity();

  static bool isLoggedIn = false;
}
