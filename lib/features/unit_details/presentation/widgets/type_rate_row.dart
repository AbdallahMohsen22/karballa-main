import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/core.dart';

class TypeRateRow extends StatelessWidget {
  final String avgRating;
  final CategoryEntity category;
  const TypeRateRow({required this.avgRating, required this.category, super.key,});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Dimensions.p30),
      child: Row(
        children: [
          Container(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: Dimensions.p24.w,
              vertical: Dimensions.p16Half.h,
            ),
            decoration: BoxDecoration(
              color: context.customColors.secondaryColor,
              borderRadius: BorderRadius.all(
                Radius.circular(
                  Dimensions.r25,
                ),
              ),
            ),
            child: Row(
              children: [
                Text(
                  num.parse(avgRating).roundToDecimalPlaces(1).toString(),
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: context.customColors.onPrimary,
                    fontWeight: Dimensions.w700Bold,
                  ),
                ),
                wGap10,
                Icon(
                  MdiIcons.star,
                  color: context.customColors.accentColor,
                ),
              ],
            ),
          ),
          wGap10,
          Container(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: Dimensions.p24.w,
              vertical: Dimensions.p16Half.h,
            ),
            decoration: BoxDecoration(
              color: context.customColors.secondaryColor,
              borderRadius: BorderRadius.all(
                Radius.circular(
                  Dimensions.r25,
                ),
              ),
            ),
            child: Center(
              child: Text(
                 isEnglish() ? category.nameEn ?? "" : category.nameAr ?? "",
                style: CustomTextStyle.kTextStyleF10.copyWith(
                  color: context.customColors.onPrimary,
                  fontWeight: Dimensions.w700Bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
