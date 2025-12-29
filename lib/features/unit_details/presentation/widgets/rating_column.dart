import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_stack/image_stack.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../../../reviews/presentation/manager/reviews_cubit.dart';

class RatingColumn extends StatelessWidget {
  final List<ReviewsEntity> reviews;
  final String avgRating;
  final num reviewableId;

  const RatingColumn({
    required this.reviews,
    required this.avgRating,
    required this.reviewableId,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final reversedReviews = reviews.reversed.toList();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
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
            decoration: BoxDecoration(
              color: context.customColors.accentColor,
              borderRadius: BorderRadius.all(
                Radius.circular(
                  Dimensions.r25,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.all(
                          Radius.circular(
                            Dimensions.r17,
                          ),
                        ),
                      ),
                      child: Icon(
                        MdiIcons.star,
                        color: context.customColors.accentColor,
                        size: 23.r,
                      ),
                    ),
                    wGap10,
                    Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              num.parse(avgRating)
                                  .roundToDecimalPlaces(1)
                                  .toString(),
                              style: CustomTextStyle.kTextStyleF18.copyWith(
                                color: context.customColors.onPrimary,
                                fontWeight: Dimensions.w700Bold,
                              ),
                            ),
                            wGap10,
                            Icon(
                              MdiIcons.star,
                              size: 23.r,
                            )
                          ],
                        ),
                        Text(
                          S.of(context).rating(reviews.length),
                          style: CustomTextStyle.kTextStyleF9.copyWith(
                            color: context.customColors.onPrimary,
                            fontWeight: Dimensions.w700Bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                ImageStack(
                  imageList: reviews
                      .map((e) =>
                          "${ApiConstants.imageUrl}${e.user!.avatar ?? ""}")
                      .toList(),
                  imageRadius: 45,
                  imageBorderWidth: 3,
                  totalCount: 4,
                  backgroundColor: context.customColors.primaryColor,
                  imageBorderColor: context.customColors.primaryColor,
                  extraCountBorderColor: context.customColors.primaryColor,
                  showTotalCount: false,
                ),
              ],
            ),
          ),
        ),
        hGap10,
        reversedReviews.length == 1
            ? commentContainer(context, reversedReviews.elementAt(0))
            : reversedReviews.length == 2
                ? Column(children: [
                    commentContainer(context, reversedReviews.elementAt(0)),
                    hGap10,
                    commentContainer(context, reversedReviews.elementAt(1))
                  ])
                :
        reversedReviews.length > 2
            ? Column(
          mainAxisSize: MainAxisSize.min,
              children: [
                commentContainer(context, reversedReviews.elementAt(0)),
                hGap10,
                commentContainer(context, reversedReviews.elementAt(1)),
                hGap10,
                GestureDetector(
                    onTap: () => context.pushNamed(
                          reviewsViewPageRoute,
                          arguments: ReviewsArgs(
                            reviews: reversedReviews,
                            reviewableId: reviewableId,
                          ),
                        ),
                    child: Container(
                      padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                      decoration: BoxDecoration(
                        color: context.customColors.primaryColor.shade100,
                        borderRadius: BorderRadius.all(
                          Radius.circular(
                            Dimensions.r15,
                          ),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          S.of(context).viewAll,
                          style: CustomTextStyle.kTextStyleF10.copyWith(
                            color: context.customColors.accentColor,
                            fontWeight: Dimensions.w700Bold,
                          ),
                        ),
                      ),
                    )),
              ],
            )
            : const SizedBox.shrink(),
      ],
    );
  }
}

Widget commentContainer(BuildContext context, ReviewsEntity review) {
  return Container(
    padding: const EdgeInsetsDirectional.all(Dimensions.p14),
    decoration: BoxDecoration(
      color: context.customColors.primaryColor.shade100,
      borderRadius: BorderRadius.all(
        Radius.circular(
          Dimensions.r25,
        ),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipOval(
                  child: CachedNetworkImageWrapper(
                    imageUrl:
                        "${ApiConstants.imageUrl}${review.user!.avatar ?? ""}",
                    height: 50.r,
                    width: 50.r,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            wGap20,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${review.user!.firstName ?? ""} ${review.user!.lastName ?? ""}",
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    color: context.customColors.onSecondary,
                    fontWeight: Dimensions.w700Bold,
                  ),
                ),
                hGap20,
                ConstrainedBox(
                  constraints:
                      BoxConstraints(maxWidth: context.queryWidth * 0.6),
                  child: Text(
                    review.review ?? "",
                    style: CustomTextStyle.kTextStyleF10.copyWith(
                      color: context.customColors.onPrimarySubtitle,
                      fontWeight: Dimensions.w700Bold,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
        hGap10,
        Text(
          review.updatedAt?.stringFormat(DateFormatType.timeAgo) ?? "",
          style: CustomTextStyle.kTextStyleF8.copyWith(
            color: context.customColors.primaryColor.shade300,
          ),
        )
      ],
    ),
  );
}
