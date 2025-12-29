part of 'reviews_cubit.dart';

@freezed
class ReviewsStates with _$ReviewsStates {
  const factory ReviewsStates.initial() = _Initial;
  const factory ReviewsStates.loading() = Loading;
  const factory ReviewsStates.success(final ReviewsEntity reviewResult) = Success;
  const factory ReviewsStates.error(final Failure failure) = Error;
}
