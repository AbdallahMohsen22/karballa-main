import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../../../reviews/presentation/manager/reviews_cubit.dart';

class ReviewContainer extends StatelessWidget {
  final num reviewableId;

  const ReviewContainer({
    required this.reviewableId,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) {
            return BlocProvider(
              create: (context) => di<ReviewsCubit>(),
              child: RatingDialog(reviewableId: reviewableId),
            );
          },
        );
      },
      child: Container(
          padding: const EdgeInsetsDirectional.all(Dimensions.p16),
          width: context.queryWidth,
          decoration: BoxDecoration(
            color: context.customColors.accentColor,
            borderRadius: BorderRadius.all(
              Radius.circular(
                Dimensions.r25,
              ),
            ),
          ),
          child: Column(
            children: [
              Text(
                S.of(context).noReviews,
                style: CustomTextStyle.kTextStyleF15.copyWith(
                  color: context.customColors.onPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              hGap10,
              Text(
                S.of(context).beTheFirstToReviewThisProperty,
                style: CustomTextStyle.kTextStyleF15.copyWith(
                  color: context.customColors.onPrimary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          )),
    );
  }
}
