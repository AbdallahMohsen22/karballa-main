import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../generated/l10n.dart';
import '../../core.dart';

class CustomAppBar extends StatelessWidget {
  final String? title;
  final VoidCallback? onTap;

  const CustomAppBar({super.key, this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsetsDirectional.all(Dimensions.p16),
        color: context.customColors.primaryColor,
        child: Row(
          children: [
            GestureDetector(
              onTap: onTap,
              child: Container(
                padding: const EdgeInsetsDirectional.all(Dimensions.p12),
                decoration: BoxDecoration(
                  color: context.customColors.primaryColor.shade100,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isEnglish()? MdiIcons.chevronLeft : MdiIcons.chevronRight,
                  color: context.customColors.onSecondary,
                ),
              ),
            ),
            wGap20,
            title != null
                ? Expanded(
                  child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                  Text(
                    title ?? "",
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      fontWeight: Dimensions.w700Bold,
                      color: context.customColors.onSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  GestureDetector(
                    onTap: () {
                      context.pushNamed(homePageRoute);
                    },
                    child: Container(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: Dimensions.p16.w,
                        vertical: Dimensions.p8,
                      ),
                      decoration: BoxDecoration(
                        color: context.customColors.accentColor,
                        borderRadius: BorderRadius.all(
                          Radius.circular(
                            Dimensions.r5,
                          ),
                        ),
                      ),
                      child: Text(
                        S.of(context).home,
                        style: CustomTextStyle.kTextStyleF15.copyWith(
                          fontWeight: Dimensions.w500Medium,
                        ),
                      ),
                    ),
                  ),
                                ],
                              ),
                )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
