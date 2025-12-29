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
import '../../data/models/change_pass_model.dart';
import '../manager/change_pass_cubit.dart';

class ChangePassView extends StatelessWidget {
  final String email;

  const ChangePassView({required this.email, super.key});

  @override
  Widget build(BuildContext context) {
    final isPass = ValueNotifier<bool>(true);
    final isPassConf = ValueNotifier<bool>(true);
    return BlocConsumer<ChangePassCubit, ChangePassStates>(
      listener: (context, state) {
         state.maybeWhen(
          success: (state) {
            if (state.success == true) {
              context..defaultSnackBar(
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
          orElse: () {
            return null;
          },
        );
      },
      builder: (context, state) {
        final changePassCubit = ChangePassCubit.get(context);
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
                            S
                                .of(context)
                                .changePassword,
                            style: CustomTextStyle.kTextStyleF25.copyWith(
                              fontWeight: Dimensions.w700Bold,
                            ),
                          ),
                          hGap30,
                          /*CustomFormField(
                            stream: const Stream.empty(),
                            onChanged: (value) {},
                            label: S.of(context).email,
                            nextAction: TextInputAction.next,
                            keyboardType: TextInputType.emailAddress,
                            preIcon: Padding(
                              padding: EdgeInsetsDirectional.symmetric(
                                  horizontal: 10.w),
                              child: SvgPicture.asset(
                                AppImages.svgs.email.path,
                                height: 20.h,
                                width: 20.w,
                              ),
                            ),
                          ),*/
                          CustomFormField(
                            stream: changePassCubit.phoneStream,
                            onChanged: (phone) {
                              changePassCubit.validatePhone(phone);
                            },
                            label: S
                                .of(context)
                                .phoneNumber,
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
                                      changePassCubit.countryCode =
                                      code.dialCode!;
                                    },
                                    onInit: (code) {
                                      changePassCubit.countryCode =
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
                                stream: changePassCubit.passStream,
                                onChanged: (pass) {
                                  changePassCubit.validatePass(pass);
                                },
                                label: S
                                    .of(context)
                                    .password,
                                nextAction: TextInputAction.next,
                                keyboardType: TextInputType.text,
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
                          ValueListenableBuilder(
                            valueListenable: isPassConf,
                            builder: (context, value, _) {
                              return CustomFormField(
                                stream: changePassCubit.passConfirmStream,
                                onChanged: (passConfirm) {
                                  changePassCubit.validatePassConfirm(
                                      passConfirm);
                                },
                                label: S
                                    .of(context)
                                    .passwordConfirmation,
                                nextAction: TextInputAction.done,
                                keyboardType: TextInputType.text,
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
                                    isPassConf.value = !isPassConf.value;
                                  },
                                  child: Icon(
                                    value ? MdiIcons.eye : MdiIcons.eyeOff,
                                  ),
                                ),
                              );
                            },
                          ),
                          hGap30,
                          CustomBtn(
                            stream: changePassCubit.validateChangePassBtnStream,
                            condition: state is! Loading,
                            label: S
                                .of(context)
                                .changePassword,
                            onPressed: () {
                              changePassCubit.userChangePass(ChangePassModel(
                                phone: "${changePassCubit
                                    .countryCode}${changePassCubit.phoneCtrl.valueOrNull}",
                                pass: changePassCubit.passCtrl.valueOrNull,
                                confirmPass: changePassCubit.passConfirmCtrl.valueOrNull,
                              ),);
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
            ],
          ),);
      },
    );
  }
}

