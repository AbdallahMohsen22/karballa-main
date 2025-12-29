import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/core.dart';
import '../../domain/entities/categories_entity.dart';

class CategoryContainer extends StatelessWidget {
  final CategoryDetailsEntity categoryDetails;
  final bool isSelected;

  const CategoryContainer(
      {required this.categoryDetails, required this.isSelected, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      /*onTap: () => context.pushNamed(
        categoryProductPageRoute,
        arguments: CategoryUnitsArgs(
          categoryId: categoryDetails.id ?? 1,
          categoryName: isEnglish()
              ? categoryDetails.nameEn ?? ""
              : categoryDetails.nameAr ?? "",
        ),
      ),*/
      child: Container(
        padding: EdgeInsetsDirectional.symmetric(horizontal: Dimensions.p8.w),
        decoration: BoxDecoration(
          color: isSelected
              ? context.customColors.secondaryColor
              : context.customColors.primaryColor.shade200,
          borderRadius: BorderRadius.all(
            Radius.circular(
              Dimensions.r5,
            ),
          ),
        ),
        child: Text(
          isEnglish()
              ? categoryDetails.nameEn ?? ""
              : categoryDetails.nameAr ?? "",
          style: CustomTextStyle.kTextStyleF15.copyWith(
            color: isSelected
                ? context.customColors.onAccent
                : context.customColors.onPrimaryDark,
          ),
        ),
      ),
    );
  }
}
