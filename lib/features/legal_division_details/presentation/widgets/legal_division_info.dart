import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/core.dart';
import '../../../../gen/assets.gen.dart';

class LegalDivisionInfo extends StatelessWidget {
  final String legalDivisionImage;
  final String legalDivisionName;
  final String legalDivisionLocation;
  const LegalDivisionInfo({required this.legalDivisionImage, required this.legalDivisionName, required this.legalDivisionLocation, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.symmetric(horizontal: Dimensions.m5),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.bottomLeft,
            children: [
              ClipOval(
                child: CachedNetworkImageWrapper(
                  imageUrl: legalDivisionImage,
                  height: 65.r,
                  width: 65.r,
                  fit: BoxFit.cover,
                ),
              ),
              SvgPicture.asset(
                AppImages.svgs.verifiedTick.path,
                height: 16.r,
                width: 16.r,
              ),
            ],
          ),
          hGap5,
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: context.queryWidth * 0.2),
            child: Text(
              legalDivisionName,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                fontWeight: Dimensions.w700Bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          hGap10,
          Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(MdiIcons.mapMarker, size: 18.sp,
                ),
                wGap5,
                Text(legalDivisionLocation,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    color: context.customColors.onPrimarySubtitle,
                  ),),
              ]
          )
        ],
      ),
    );
  }
}
