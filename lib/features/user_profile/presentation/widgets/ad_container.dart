import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/core.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../generated/l10n.dart';


class AdContainer extends StatelessWidget {
  const AdContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
        children: [
          Image.asset(
            AppImages.images.house.path,
            height: 84.r,
            width: 83.r,
            fit: BoxFit.cover,
          ),
          wGap10,
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: context.queryWidth * 0.6,
            ),
            child: Text(
              S.of(context).putYourPropertyForRentInKarballaRealEstate,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: context.customColors.onPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
