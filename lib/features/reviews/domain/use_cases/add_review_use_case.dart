import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../repositories/reviews_repo.dart';

class AddReviewUseCase {
  final ReviewsRepo _reviewsRepo;

  AddReviewUseCase({required ReviewsRepo reviewsRepo}) : _reviewsRepo = reviewsRepo;

  Future<Either<Failure, ReviewsEntity>> call(ReviewsModel reviewsModel) async => await _reviewsRepo.addReview(reviewsModel);
}