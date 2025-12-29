import 'package:dartz/dartz.dart';
import 'package:karballa/core/core.dart';

import '../../domain/entities/social_media_links_entity.dart';
import '../../domain/repositories/social_media_repo.dart';

class SocialMediaRepoImpl implements SocialMediaRepo {
  final ApiClient _socialMediaService;

  SocialMediaRepoImpl({required ApiClient socialMediaService})
      : _socialMediaService = socialMediaService;

  @override
  Future<Either<Failure, SocialMediaLinksEntity>> getSocialMediaLinks() async {
    return await executeAndHandleError(
      () => _socialMediaService.getSocialMediaLinks(),
    );
  }
}
