import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:toastification/toastification.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';
import '../../../curved_painter.dart';
import '../../data/models/forget_pass_model.dart';
import '../manager/forgot_pass_cubit.dart';

class ForgotPassView extends StatelessWidget {
  const ForgotPassView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgotPassCubit, ForgotPassStates>(
      listener: (context, state) {
        final ForgotPassCubit forgotPassCubit = ForgotPassCubit.get(context);
        state.maybeWhen(
          success: (state) {
            if (state.success == true) {
              if (state.data!.role == "user") {
                context
                  ..defaultSnackBar(
                    title: S.of(context).success,
                    description: state.message ?? "",
                    type: ToastificationType.success,
                  )
                  ..pushNamed(
                    changePassPageRoute,
                    arguments: AuthArgs(
                      phone:
                          forgotPassCubit.phoneCtrl.valueOrNull.isNullOrEmpty(),
                    ),
                  );
              } else {
                context.defaultSnackBar(
                  title: S.of(context).success,
                  description: S.of(context).changePassRequestSuccess,
                  type: ToastificationType.success,
                );
              }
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
        final forgotPassCubit = ForgotPassCubit.get(context);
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
                      size: Size(context.queryWidth, 200.h),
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
                            S.of(context).forgot,
                            style: CustomTextStyle.kTextStyleF25.copyWith(
                              fontWeight: Dimensions.w700Bold,
                            ),
                          ),
                          hGap30,
                          CustomFormField(
                            stream: forgotPassCubit.phoneStream,
                            onChanged: (phone) {
                              forgotPassCubit.validatePhone(phone);
                            },
                            label: S.of(context).phoneNumber,
                            nextAction: TextInputAction.next,
                            keyboardType: TextInputType.number,
                            preIcon: Padding(
                              padding: EdgeInsetsDirectional.symmetric(
                                  horizontal: 10.w),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset(
                                    AppImages.svgs.phone.path,
                                    height: 20.h,
                                    width: 20.w,
                                  ),
                                  CountryCodePicker(
                                    initialSelection: 'IQ',
                                    favorite: const ['964', 'IQ'],
                                    onChanged: (code) {
                                      forgotPassCubit.countryCode =
                                          code.dialCode!;
                                    },
                                    onInit: (code) {
                                      forgotPassCubit.countryCode =
                                          code!.dialCode!;
                                    },
                                    textStyle: CustomTextStyle.kTextStyleF12,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          hGap30,
                          CustomBtn(
                            stream: forgotPassCubit.validateForgotPassBtn,
                            condition: state is! Loading,
                            label: S.of(context).continueBtn,
                            onPressed: () {
                              forgotPassCubit.userForgotPass(
                                ForgetPassModel(
                                  phone:
                                      "${forgotPassCubit.countryCode}${forgotPassCubit.phoneCtrl.valueOrNull}",
                                ),
                              );
                            },
                            fgColor: context.customColors.onPrimary,
                          ),
                          hGap70,
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 40,
                right: 20,
                child: GestureDetector(
                  onTap: () => context.pop(null),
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
              ),
            ],
          ),
        );
      },
    );
  }
}
