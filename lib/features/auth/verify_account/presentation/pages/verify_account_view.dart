import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pinput/pinput.dart';
import 'package:styled_text/styled_text.dart';
import 'package:toastification/toastification.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';
import '../../../curved_painter.dart';
import '../../data/models/verify_account_model.dart';
import '../manager/verify_account_cubit.dart';

class VerifyAccountView extends StatefulWidget {
  final String phone;
  final String otp;

  const VerifyAccountView({required this.phone, required this.otp, super.key});

  @override
  State<VerifyAccountView> createState() => _VerifyAccountViewState();
}

class _VerifyAccountViewState extends State<VerifyAccountView> {
  late final TextEditingController pinCtrl;
  late final GlobalKey<FormState> formKey;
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
  void initState() {
    super.initState();
    formKey = GlobalKey<FormState>();
    pinCtrl = TextEditingController();
  }

  @override
  void dispose() {
    pinCtrl.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VerifyAccountCubit,
        VerifyAccountStates>(
      listener: (context, state) {
        state.maybeWhen(
          success: (state) {
            if (state.success == true) {
              context
                ..defaultSnackBar(
                  title: S.of(context).success,
                  description: state.message ?? "",
                  type: ToastificationType.success,
                )
                ..pushNamed(loginPageRoute);
            } else {
              context.defaultSnackBar(
                title: S.of(context).error,
                description: state.message ?? "",
                type: ToastificationType.error,
              );
            }
          },
          error: (failure) {
            context.defaultSnackBar(
              title: S.of(context).GeneralMessages_stateError(failure.code),
              description: failure.message,
              type: ToastificationType.error,
            );
          },
          resendCode: (state) {
            if (state.success == true) {
              context
                ..defaultSnackBar(
                  title: S.of(context).success,
                  description: state.message ?? "",
                  type: ToastificationType.success,
                )
                ..pushNamed(loginPageRoute);
            } else {
              context.defaultSnackBar(
                title: S.of(context).error,
                description: state.message ?? "",
                type: ToastificationType.error,
              );
            }
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final verifyAccountCubit =
        VerifyAccountCubit.get(context);
        return Scaffold(
          body: Form(
            key: formKey,
            child: Stack(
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
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomPaint(
                          size: Size(context.queryWidth, 150.h),
                          painter: CurvedPainter(),
                        ),
                        Container(
                          padding:
                          const EdgeInsetsDirectional.all(Dimensions.p16),
                          color: AppColors.primaryWhite,
                          width: context.queryWidth,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              hGap20,
                              Text(
                                S
                                    .of(context)
                                    .enterTheCode,
                                style: CustomTextStyle.kTextStyleF25.copyWith(
                                  fontWeight: Dimensions.w700Bold,
                                ),
                              ),
                              hGap10,
                              StyledText(
                                text: S
                                    .of(context)
                                    .enterThe4NumbersThatWereSentToYourPhone(
                                    widget.phone),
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
                                  length: 6,
                                  onChanged: (code) {
                                    // pinCtrl.text = code;
                                  },
                                  controller: pinCtrl,
                                  validator: (value) {
                                    return value == widget.otp ? null : S.of(context).pinIsIncorrect;
                                  },
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment:
                                  CrossAxisAlignment.center,
                                  defaultPinTheme: PinTheme(
                                    height: context.queryWidth / 5,
                                    width: 74.25.r,
                                    textStyle: CustomTextStyle.kPinTextStyle,
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryWhite.shade100,
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(Dimensions.r10,),),
                                      border: Border.all(
                                        color: AppColors.primaryWhite.shade100,
                                        width: 1.6,
                                      ),
                                    ),
                                  ),
                                  focusedPinTheme: PinTheme(
                                    height: context.queryWidth / 5,
                                    width: 74.25.r,
                                    textStyle: CustomTextStyle.kPinTextStyle,
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryWhite.shade100,
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(Dimensions.r10,),),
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
                                    AppImages.svgs.timer.path, height: 20.h,
                                    width: 20.w,),
                                  wGap10,
                                  Text("$_remainingTime",
                                    style: CustomTextStyle.kTextStyleF12,)
                                ],
                              ),
                              hGap30,
                              CustomBtn(
                                stream: Stream.value(true),
                                condition: state is! Loading,
                                label: S
                                    .of(context)
                                    .enterConfirmationCode,
                                onPressed: () {
                                  if (formKey.currentState!.validate()) {
                                    verifyAccountCubit.verifyUserAccount(
                                      VerifyAccountModel(
                                        phone: widget.phone,
                                        code: num.parse(pinCtrl.text),
                                      ),);
                                    startTimer();
                                  }
                                },
                                fgColor: context.customColors.onPrimary,
                              ),
                              hGap10,
                              TextButton(
                                onPressed: _remainingTime > 0 ? () {
                                  verifyAccountCubit.resendCode(
                                    VerifyAccountModel(
                                      phone: widget.phone,
                                    ),);
                                } : null,
                                child: StyledText(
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
                                      style: CustomTextStyle.kTextStyleF12
                                          .copyWith(
                                        fontWeight: Dimensions.w700Bold,
                                        color: context.customColors.onAccent,
                                      ),
                                    ),
                                  },
                                ),
                              ),
                              hGap70,
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
