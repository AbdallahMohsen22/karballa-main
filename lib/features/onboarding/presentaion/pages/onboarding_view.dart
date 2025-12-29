import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:karballa/core/core.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:styled_text/styled_text.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../generated/l10n.dart';

part '../manager/onboarding_view_controller.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends OnboardingViewController {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView.builder(
            controller: _indicatorController,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
              logI("Current Index: $currentIndex");
              logI("Title: ${_onBoardingData[currentIndex]["title"]}");
            },
            itemCount: _onBoardingData.length,
            itemBuilder: (context, index) {
              return Container(
                width: context.queryWidth,
                height: context.queryHeight,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(_onBoardingData[index]["img"] ?? ""),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsetsDirectional.all(Dimensions.p20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Dimensions.r30),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: Container(
                  height: context.queryHeight / 2.5,
                  padding: EdgeInsetsDirectional.symmetric(
                      horizontal: Dimensions.p16.w, vertical: Dimensions.p25.h),
                  decoration: BoxDecoration(
                    color: AppColors.primaryWhite.withValues(alpha: 0.04),
                    borderRadius: BorderRadius.circular(Dimensions.r30),
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primaryWhite,
                        AppColors.primaryWhite.withValues(alpha: 0),
                        AppColors.primaryWhite.withValues(alpha: 0.7),
                      ],
                    ),
                    backgroundBlendMode: BlendMode.overlay,
                  ),
                  child: Column(
                    children: [
                      ConstrainedBox(
                        constraints:
                            BoxConstraints(maxWidth: context.queryWidth * 0.8),
                        child: StyledText(
                          text: _onBoardingData[currentIndex]["title"] ?? "",
                          style: CustomTextStyle.kTextStyleF25.copyWith(
                            color: context.customColors.onPrimary,
                          ),
                          tags: {
                            "a": StyledTextTag(
                              style: CustomTextStyle.kTextStyleF25.copyWith(
                                color: context.customColors.onAccent,
                              ),
                            ),
                          },
                        ),
                      ),
                      const Spacer(),
                      continueRow(context, () {
                        if (currentIndex < _onBoardingData.length - 1) {
                          setState(() {
                            currentIndex += 1;
                            /*_carouselController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.linear,
                            );*/
                            _indicatorController.animateToPage(
                              currentIndex,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.linear,
                            );
                          });
                        } else {
                          context.pushNamed(authPageRoute);
                        }
                      }, () {
                        context.pushNamed(authPageRoute);
                      }),
                      hGap10,
                      SmoothPageIndicator(
                        controller: _indicatorController, // PageController
                        count: _onBoardingData.length,
                        effect: ScrollingDotsEffect(
                          dotColor:
                              AppColors.primaryWhite.withValues(alpha: 0.5),
                          activeDotColor: AppColors.primaryWhite,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget continueRow(BuildContext context, VoidCallback next, VoidCallback skip) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      TextButton(
        onPressed: skip,
        child: Text(
          S.of(context).skip.toUpperCase(),
          style: CustomTextStyle.kTextStyleF17.copyWith(
            color: context.customColors.onPrimaryVariant.withValues(alpha: 0.6),
          ),
        ),
      ),
      GestureDetector(
        onTap: next,
        child: Container(
          padding: EdgeInsetsDirectional.symmetric(
              horizontal: Dimensions.p16.w, vertical: Dimensions.p18.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primaryWhite.withValues(alpha: 0.9),
                AppColors.primaryWhite.withValues(alpha: 0.6),
              ],
            ),
            borderRadius: const BorderRadius.all(
              Radius.circular(
                Dimensions.p20,
              ),
            ),
          ),
          child: Center(
            child: Text(
              S.of(context).next.toUpperCase(),
              style: CustomTextStyle.kTextStyleF17,
            ),
          ),
        ),
      ),
    ],
  );
}
