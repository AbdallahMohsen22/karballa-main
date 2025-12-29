import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/social_media_links_entity.dart';

abstract class SocialMediaRepo {
  Future<Either<Failure, SocialMediaLinksEntity>> getSocialMediaLinks();
}