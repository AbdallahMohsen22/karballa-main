import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';

abstract class ReviewsRepo {
  Future<Either<Failure, ReviewsEntity>> addReview(ReviewsModel reviewsModel);
}