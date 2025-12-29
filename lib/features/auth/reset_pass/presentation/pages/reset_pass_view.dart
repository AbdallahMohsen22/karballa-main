import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pinput/pinput.dart';
import 'package:styled_text/styled_text.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';
import '../../../curved_painter.dart';
import '../manager/reset_pass_cubit.dart' as resetPass;

class ResetPassView extends StatefulWidget {
  final String email;

  const ResetPassView({required this.email, super.key});

  @override
  State<ResetPassView> createState() => _ResetPassViewState();
}

class _ResetPassViewState extends State<ResetPassView> {
  TextEditingController pinCtrl = TextEditingController();
  int _remainingTime = 60; // 60 seconds
  Timer? _timer;

  void startTimer() {
    if (_timer != null) {
      _timer!.cancel();
    }
    setState(() {
      _remainingTime = 60;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingTime > 0) {
          _remainingTime--;
        } else {
          timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<resetPass.ResetPassCubit, resetPass.ResetPassStates>(
      listener: (context, state) {
        /*state.maybeWhen(
          success: (state) {
            if (state.success == true) {
              context
                ..defaultSnackBar(
                  title: S.of(context).otpCorrect,
                  description:
                      S.of(context).otpIsCorrectYouCanChangeYourPasswordNow,
                  type: ToastificationType.success,
                  textColor: AppColors.blackText,
                )
                ..pushNamed(
                  changePassPageRoute,
                  arguments: AuthArgs(
                    email: widget.email,
                  ),
                );
            } else {
              context.defaultSnackBar(
                title: S.of(context).otpIncorrect,
                description: S
                    .of(context)
                    .theOtpEnteredIsIncorrectPleaseCheckYourEmailAnd,
                type: ToastificationType.error,
              );
            }
          },
          error: (failure) {
            context.defaultSnackBar(
              title: S.of(context).errorText,
              description: S
                  .of(context)
                  .error(failure.code.toString(), failure.message),
              type: ToastificationType.error,
            );
          },
          orElse: () {},
        );*/
      },
      builder: (context, state) {
        // final resetPassCubit = resetPass.ResetPassCubit.get(context);
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  AppImages.images.authBg.path,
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
                      size: Size(context.queryWidth, 150.h),
                      painter: CurvedPainter(),
                    ),
                    Container(
                      padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                      color: AppColors.primaryWhite,
                      width: context.queryWidth,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          hGap20,
                          Text(
                            S.of(context).enterTheCode,
                            style: CustomTextStyle.kTextStyleF25.copyWith(
                              fontWeight: Dimensions.w700Bold,
                            ),
                          ),
                          hGap10,
                          StyledText(
                            text: S
                                .of(context)
                                .enterThe4NumbersThatWereSentToYourPhone(
                                    0123456789),
                            style: CustomTextStyle.kTextStyleF12.copyWith(
                              color: context.customColors.onPrimarySubtitle,
                            ),
                            tags: {
                              "a": StyledTextTag(
                                style: CustomTextStyle.kTextStyleF12.copyWith(
                                  fontWeight: Dimensions.w700Bold,
                                  color: context.customColors.onSecondary,
                                ),
                              ),
                            },
                          ),
                          hGap30,
                          Padding(
                            padding: const EdgeInsetsDirectional.symmetric(
                                horizontal: Dimensions.p57),
                            child: Pinput(
                              onChanged: (code) {
                                // verifyAccountCubit.validateCode(code);
                              },
                              controller: pinCtrl,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              defaultPinTheme: PinTheme(
                                height: context.queryWidth / 5,
                                // width: 74.25.r,
                                textStyle: CustomTextStyle.kPinTextStyle,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryWhite.shade100,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(
                                      Dimensions.r10,
                                    ),
                                  ),
                                  border: Border.all(
                                    color: AppColors.primaryWhite.shade100,
                                    width: 1.6,
                                  ),
                                ),
                              ),
                              focusedPinTheme: PinTheme(
                                height: context.queryWidth / 5,
                                // width: 74.25.r,
                                textStyle: CustomTextStyle.kPinTextStyle,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryWhite.shade100,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(
                                      Dimensions.r10,
                                    ),
                                  ),
                                  border: Border.all(
                                    color: AppColors.onAccent,
                                    width: 1.6,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          hGap30,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                AppImages.svgs.timer.path,
                                height: 20.h,
                                width: 20.w,
                              ),
                              wGap10,
                              Text(
                                "$_remainingTime",
                                style: CustomTextStyle.kTextStyleF12,
                              )
                            ],
                          ),
                          hGap30,
                          CustomBtn(
                            stream: Stream.value(true),
                            condition: true,
                            label: S.of(context).enterConfirmationCode,
                            onPressed: () {
                              context.pushNamed(changePassPageRoute,
                                  arguments: AuthArgs(phone: 'm@gmail.com'));
                              // startTimer();
                            },
                            fgColor: context.customColors.onPrimary,
                          ),
                          hGap10,
                          StyledText(
                            text: S
                                .of(context)
                                .didntReceiveTheVerificationCoderesendTheVerificationCode,
                            style: CustomTextStyle.kTextStyleF12.copyWith(
                              fontWeight: Dimensions.w700Bold,
                              color: context.customColors.onSecondary,
                            ),
                            tags: {
                              "a": StyledTextActionTag(
                                (string, attrs) =>
                                    context.pushNamed(loginPageRoute),
                                style: CustomTextStyle.kTextStyleF12.copyWith(
                                  fontWeight: Dimensions.w700Bold,
                                  color: context.customColors.onAccent,
                                ),
                              ),
                            },
                          ),
                          hGap70,
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
