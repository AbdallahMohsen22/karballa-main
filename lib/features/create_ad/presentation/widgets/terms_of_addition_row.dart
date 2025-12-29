import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';

class TermsOfAdditionRow extends StatelessWidget {
  const TermsOfAdditionRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          S.of(context).createAdFormIndividuals,
          style: CustomTextStyle.kTextStyleF14,
        ),
        GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => _termsOfAdditionDialog(context),
            );
          },
          child: Container(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: Dimensions.p16.w,
              vertical: Dimensions.p8,
            ),
            decoration: BoxDecoration(
              color: context.customColors.errorColor,
              borderRadius: BorderRadius.all(
                Radius.circular(
                  Dimensions.r5,
                ),
              ),
            ),
            child: Text(
              S.of(context).termsOfAddition,
              style: CustomTextStyle.kTextStyleF15.copyWith(
                color: context.customColors.onPrimary,
                fontWeight: Dimensions.w500Medium,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

Widget _termsOfAdditionDialog(BuildContext context) {
  return AlertDialog(
    title: Text(
      S.of(context).termsOfAddition,
      style: CustomTextStyle.kTextStyleF20.copyWith(
        fontWeight: Dimensions.w700Bold,
      ),
    ),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "- ${S.of(context).includePropertyImagesOnly}",
          style: CustomTextStyle.kTextStyleF18,
        ),
        Text(
          "- ${S.of(context).enterPriceCorrectly}",
          style: CustomTextStyle.kTextStyleF18,
        ),
        Text(
          "- ${S.of(context).enterBasicDetails}",
          style: CustomTextStyle.kTextStyleF18,
        ),
        Text(
          "- ${S.of(context).selectDetailsAccurately}",
          style: CustomTextStyle.kTextStyleF18,
        ),
        Text(
          "- ${S.of(context).mentionAreaSize}",
          style: CustomTextStyle.kTextStyleF18,
        ),
        Text(
          "- ${S.of(context).writeInSimpleArabic}",
          style: CustomTextStyle.kTextStyleF18,
        ),
      ],
    ),
  );
}
