import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';

class SearchBar extends StatelessWidget {
  const SearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.all(Dimensions.p16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(Dimensions.r20,),),
      ),
      child: Row(
        children: [
          Icon(MdiIcons.magnify, size: 17.r),
          wGap10,
          Text(
            S.of(context).findAHomeApartment,
            style: CustomTextStyle.kTextStyleF10.copyWith(
              fontWeight: Dimensions.w300Light,
              color: AppColors.primaryWhite.shade300,
            ),
          ),
        ],
      ),
    );
  }
}
