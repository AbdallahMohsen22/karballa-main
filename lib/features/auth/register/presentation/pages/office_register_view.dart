import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:styled_text/styled_text.dart';
import 'package:toastification/toastification.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';
import '../../../curved_painter.dart';
import '../../data/models/register_model.dart';
import '../manager/register_cubit.dart';
import '../widgets/office_register_form.dart';

class OfficeRegisterView extends StatelessWidget {
  const OfficeRegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterStates>(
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
                /*..pushNamed(
                  verifyAccountPageRoute,
                  arguments: AuthArgs(
                    phone: state.data!.phone ?? "",
                    otp: state.data!.otp ?? "",
                  ),
                );*/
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
          orElse: () {},
        );
      },
      builder: (context, state) {
        final registerCubit = RegisterCubit.get(context);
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
                              S.of(context).register,
                              style: CustomTextStyle.kTextStyleF25.copyWith(
                                fontWeight: Dimensions.w700Bold,
                              ),
                            ),
                            hGap30,
                            const OfficeRegisterForm(),
                            hGap30,
                            CustomBtn(
                              stream: registerCubit.officeRegisterBtnStream,
                              condition: state is! Loading,
                              label: S.of(context).register,
                              onPressed: () {
                                registerCubit.userRegister(
                                  RegisterModel(
                                    officeName:
                                    registerCubit.officeNameCtrl.valueOrNull,
                                    officeAddress:
                                    registerCubit.officeAddressCtrl.valueOrNull,
                                    phone:
                                    "${registerCubit.countryCode}${registerCubit.phoneCtrl.valueOrNull}",
                                    pass: registerCubit.passCtrl.valueOrNull,
                                    confirmPass:
                                    registerCubit.passConfCtrl.valueOrNull,
                                  ),
                                );
                              },
                              fgColor: context.customColors.onPrimary,
                            ),
                            hGap10,
                            StyledText(
                              text: S.of(context).alreadyHaveAnAccount,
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
                            hGap120,

                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
