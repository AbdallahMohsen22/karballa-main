import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/social_media_links_entity.dart';
import '../repositories/social_media_repo.dart';

class GetSocialMediaLinksUseCase {
  final SocialMediaRepo _socialMediaRepo;

  GetSocialMediaLinksUseCase({required SocialMediaRepo socialMediaRepo}) : _socialMediaRepo = socialMediaRepo;

  Future<Either<Failure, SocialMediaLinksEntity>> call() async => await _socialMediaRepo.getSocialMediaLinks();
}