import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/core.dart';

class ReviewItem extends StatelessWidget {
  final ReviewsEntity review;
  const ReviewItem({required this.review, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.all(Dimensions.p14),
      margin: const EdgeInsetsDirectional.symmetric(horizontal: Dimensions.m16, vertical: Dimensions.m10),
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
            review.updatedAt!.stringFormat(DateFormatType.timeAgo),
            style: CustomTextStyle.kTextStyleF8.copyWith(
              color: context.customColors.primaryColor.shade300,
            ),
          )
        ],
      ),
    );
  }
}
