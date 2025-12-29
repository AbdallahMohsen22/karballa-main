import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/core.dart';
import '../manager/reviews_cubit.dart';
import '../widgets/review_item.dart';

class ReviewsView extends StatelessWidget {
  final List<ReviewsEntity> reviews;
  final num reviewableId;

  const ReviewsView({required this.reviews, required this.reviewableId, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                hGap120,
                Expanded(
                  child: ListView.builder(
                    itemCount: reviews.length,
                    itemBuilder: (context, index) {
                      return ReviewItem(review: reviews[index]);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                  child: CustomBtn(
                    stream: Stream.value(true),
                    condition: true,
                    label: "Add Review",
                    onPressed: () {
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
                  ),
                ),
              ],
            ),
            CustomAppBar(
              title: "All Reviews",
              onTap: () => context.pop(null),
            )
          ],
        ),
      ),
    );
  }
}
