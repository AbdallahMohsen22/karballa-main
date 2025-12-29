import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/core.dart';

class ProfileItem extends StatelessWidget {
  final String icon;
  final String label;
  const ProfileItem({required this.icon, required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.all(Dimensions.p24),
      decoration: BoxDecoration(
        color: AppColors.primaryWhite.shade100,
        borderRadius: BorderRadius.all(
          Radius.circular(
            Dimensions.r25,
          ),
        ),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            icon,
            height: 20.r,
            width: 20.r,
            fit: BoxFit.cover,
          ),
          wGap30,
          Text(
            label,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              color: context.customColors.onSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
