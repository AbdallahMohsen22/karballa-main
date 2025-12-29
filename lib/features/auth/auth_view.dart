import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/core.dart';
import '../../gen/assets.gen.dart';
import '../../generated/l10n.dart';
import 'curved_painter.dart';

class AuthView extends StatelessWidget {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppImages.images.onboarding4.path,
              height: context.queryHeight,
              width: context.queryWidth,
              fit: BoxFit.cover,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CustomPaint(
                  size: Size(context.queryWidth, 200.h),
                  painter: CurvedPainter(),
                ),
                Container(
                  padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                  color: AppColors.primaryWhite,
                  height: context.queryHeight / 2,
                  width: context.queryWidth,
                  child: Column(
                    children: [
                      /*Text(
                        S.of(context).readyToExplore,
                        style: CustomTextStyle.kTextStyleF25,
                      ),
                      hGap30,*/
                      CustomBtn(
                        stream: Stream.value(true),
                        condition: true,
                        label: S.of(context).registerAsUser,
                        onPressed: () => context.pushNamed(registerPageRoute),
                        fgColor: context.customColors.onPrimary,
                      ),
                      hGap10,
                      CustomBtn(
                        stream: Stream.value(true),
                        condition: true,
                        label: S.of(context).registerAsOffice,
                        onPressed: () => context.pushNamed(officeRegisterPageRoute),
                        fgColor: context.customColors.onPrimary,
                      ),
                      hGap10,
                      TextButton(
                        onPressed: () {
                          AppVars.isLoggedIn = false;
                          context.pushNamed(homePageRoute);
                        },
                        child: Text(S.of(context).continueAsAGuest, style: CustomTextStyle.kTextStyleF12.copyWith(
                          color: context.customColors.onAccent,
                        ),),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
