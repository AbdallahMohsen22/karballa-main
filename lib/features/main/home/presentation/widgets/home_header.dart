import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';

class HomeHeader extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const HomeHeader({required this.scaffoldKey, super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        width: context.queryWidth,
        decoration: BoxDecoration(
          color: context.customColors.secondaryColor,
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      scaffoldKey.currentState!.openDrawer();
                    },
                    icon: Icon(
                      MdiIcons.menu,
                      color: context.customColors.primaryColor,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (AppVars.isLoggedIn) {
                        context.pushNamed(createAdPageRoute);
                      } else {
                        context.pushNamed(
                          loginPageRoute,
                        );
                      }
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
                        S.of(context).addAnAd,
                        style: CustomTextStyle.kTextStyleF15.copyWith(
                          fontWeight: Dimensions.w500Medium,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              /*Row(
              children: [
                SvgPicture.asset(
                  AppImages.svgs.notification.path,
                  height: 24.r,
                  width: 24.r,
                ),
                wGap20,
                SvgPicture.asset(
                  AppImages.svgs.map.path,
                  height: 24.r,
                  width: 24.r,
                ),
              ],
            ),*/
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.symmetric(horizontal: Dimensions.p12),
                    child: GestureDetector(
                      onTap: () => context.pushNamed(homePageRoute),
                      child: SvgPicture.asset(
                        AppImages.svgs.cleanLogo.path,
                        height: 60.h,
                        width: 60.w,
                      ),
                    ),
                  ),
                  hGap10
                ],
              )
              /*Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(Dimensions.r15),
                  child: CachedNetworkImageWrapper(
                    imageUrl: "${ApiConstants.imageUrl}${UserDataUtils.instance!.avatar ?? ""}",
                    height: 44.r,
                    width: 44.r,
                    fit: BoxFit.cover,
                  ),
                ),
                wGap20,
                Column(
                  children: [
                    StyledText(text: S.of(context).hello(UserDataUtils.instance!.firstName ?? ""),
                      style: CustomTextStyle.kTextStyleF14,
                      tags: {
                        "a": StyledTextTag(
                          style: CustomTextStyle.kTextStyleF24,
                        )
                      },
                    )
                  ],
                )
              ],
            ),*/
            ],
          ),
        ),
      ),
    );
  }
}
