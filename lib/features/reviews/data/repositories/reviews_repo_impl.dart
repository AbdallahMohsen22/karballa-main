import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../domain/repositories/reviews_repo.dart';

class ReviewsRepoImpl implements ReviewsRepo {
  final ApiClient _reviewsService;

  ReviewsRepoImpl({required ApiClient reviewsService})
      : _reviewsService = reviewsService;

  @override
  Future<Either<Failure, ReviewsEntity>> addReview(
      ReviewsModel reviewsModel) async {
    return await executeAndHandleError(
      () => _reviewsService.addReview(
        AppVars.bearerToken,
        reviewsModel,
      ),
    );
  }
}
