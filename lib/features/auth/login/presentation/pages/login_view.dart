import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:styled_text/styled_text.dart';
import 'package:toastification/toastification.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';
import '../../../curved_painter.dart';
import '../../data/models/fcm_model.dart';
import '../../data/models/login_model.dart';
import '../manager/login_cubit.dart';
import '../widgets/login_options_row.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final isPass = ValueNotifier<bool>(true);
    return BlocConsumer<LoginCubit, LoginStates>(
      listener: (context, state) {
        final loginCubit = LoginCubit.get(context);
        state.maybeWhen(
          success: (state) {
            if (state.success == true) {
              context
                ..defaultSnackBar(
                  title: S.of(context).success,
                  description: state.message ?? "",
                  type: ToastificationType.success,
                )
                ..pushNamed(homePageRoute);
              UserDataUtils.setInstance(state.userData!);
              AppVars.userToken = UserDataUtils.instance!.accessToken;
              AppVars.isLoggedIn = true;
              logI("isLoggedIn: ${AppVars.isLoggedIn}");

              loginCubit.updateFcmDeviceToken(
                FcmModel(
                  fcmDeviceToken: AppVars.fcmToken,
                ),
              );

              CacheHelper.setSecuredString(
                  "phone", state.userData!.phone ?? "");
              CacheHelper.setSecuredString(
                  "pass", loginCubit.passCtrl.valueOrNull ?? "");
              CacheHelper.setSecuredString(
                  "userId", state.userData!.id.toString());
              CacheHelper.setSecuredString(
                  "accessToken", state.userData!.accessToken ?? "");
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
              title: "Error ${failure.code}",
              description: failure.message,
              type: ToastificationType.error,
            );
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final loginCubit = LoginCubit.get(context);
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
                        size: Size(context.queryWidth, 50.h),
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
                              S.of(context).login,
                              style: CustomTextStyle.kTextStyleF25.copyWith(
                                fontWeight: Dimensions.w700Bold,
                              ),
                            ),
                            hGap30,
                            CustomFormField(
                              stream: loginCubit.phoneStream,
                              onChanged: (phone) {
                                loginCubit.validatePhone(phone);
                              },
                              label: S.of(context).phoneNumber,
                              preIcon: Padding(
                                padding: EdgeInsetsDirectional.symmetric(
                                  horizontal: 10.w,
                                ),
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
                                        loginCubit.countryCode = code.dialCode!;
                                      },
                                      onInit: (code) {
                                        loginCubit.countryCode =
                                            code!.dialCode!;
                                      },
                                      textStyle: CustomTextStyle.kTextStyleF12,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            hGap10,
                            ValueListenableBuilder(
                              valueListenable: isPass,
                              builder: (context, value, _) {
                                return CustomFormField(
                                  stream: loginCubit.passStream,
                                  onChanged: (pass) {
                                    loginCubit.validatePass(pass);
                                  },
                                  label: S.of(context).password,
                                  isPassword: value,
                                  preIcon: Padding(
                                    padding: EdgeInsetsDirectional.symmetric(
                                        horizontal: 10.w),
                                    child: SvgPicture.asset(
                                      AppImages.svgs.lock.path,
                                      height: 20.h,
                                      width: 20.w,
                                    ),
                                  ),
                                  postIcon: GestureDetector(
                                    onTap: () {
                                      isPass.value = !isPass.value;
                                    },
                                    child: Icon(
                                      value ? MdiIcons.eye : MdiIcons.eyeOff,
                                    ),
                                  ),
                                );
                              },
                            ),
                            hGap10,
                            const LoginOptionsRow(),
                            hGap30,
                            CustomBtn(
                              stream: loginCubit.validBtnStream,
                              condition: state is! Loading,
                              label: S.of(context).login,
                              onPressed: () {
                                loginCubit.userLogin(
                                  LoginModel(
                                    phone:
                                        "${loginCubit.countryCode}${loginCubit.phoneCtrl.valueOrNull}",
                                    password: loginCubit.passCtrl.valueOrNull,
                                  ),
                                );
                              },
                              fgColor: context.customColors.onPrimary,
                            ),
                            hGap10,
                            StyledText(
                              text: S.of(context).dontHaveAnAccount,
                              style: CustomTextStyle.kTextStyleF12.copyWith(
                                fontWeight: Dimensions.w700Bold,
                                color: context.customColors.onSecondary,
                              ),
                              tags: {
                                "a": StyledTextActionTag(
                                  (string, attrs) =>
                                      context.pushNamed(registerPageRoute),
                                  style: CustomTextStyle.kTextStyleF12.copyWith(
                                    fontWeight: Dimensions.w700Bold,
                                    color: context.customColors.onAccent,
                                  ),
                                ),
                                "b": StyledTextActionTag(
                                  (string, attrs) => context
                                      .pushNamed(officeRegisterPageRoute),
                                  style: CustomTextStyle.kTextStyleF12.copyWith(
                                    fontWeight: Dimensions.w700Bold,
                                    color: context.customColors.onAccent,
                                  ),
                                ),
                                "c": StyledTextActionTag(
                                  (string, attrs) {
                                    AppVars.isLoggedIn = false;
                                    context.pushNamed(homePageRoute);
                                  },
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
                      Container(
                        height: 150.h,
                        color: AppColors.primaryWhite,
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
