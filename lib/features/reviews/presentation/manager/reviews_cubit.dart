import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:karballa/features/reviews/domain/use_cases/add_review_use_case.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../core/core.dart';

part 'reviews_states.dart';

part 'reviews_cubit.freezed.dart';

class ReviewsCubit extends Cubit<ReviewsStates> {
  ReviewsCubit({required AddReviewUseCase addReviewUseCase})
      : _addReviewUseCase = addReviewUseCase,
        super(const ReviewsStates.initial());

  static ReviewsCubit get(BuildContext context) =>
      BlocProvider.of<ReviewsCubit>(context);

  final AddReviewUseCase _addReviewUseCase;

  Future<void> addReview(ReviewsModel reviewsModel) async {
    emit(const ReviewsStates.loading());

    final result = await _addReviewUseCase.call(reviewsModel);

    result.fold(
      (failure) => emit(ReviewsStates.error(failure)),
      (reviewsEntity) => emit(ReviewsStates.success(reviewsEntity)),
    );
  }

  num rating = 0.0;

  final reviewCtrl = BehaviorSubject<String>();

  Stream<String> get reviewStream => reviewCtrl.stream;

  void reviewChanged(String review) {
    if (review.isEmpty) {
      reviewCtrl.sink.addError("Please enter your review");
    } else {
      reviewCtrl.sink.add(review);
    }
  }

  Stream<bool> get validBtnStream => Rx.combineLatest2(
        reviewStream,
        reviewCtrl.stream,
        (a, b) => true,
      );

  @override
  Future<void> close() {
    reviewCtrl.close();
    return super.close();
  }
}
