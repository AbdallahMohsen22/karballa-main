import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';
import '../manager/register_cubit.dart';

class RegisterForm extends StatelessWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    final isPass = ValueNotifier<bool>(true);
    final isPassConf = ValueNotifier<bool>(true);
    final registerCubit = RegisterCubit.get(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Flexible(
              child: CustomFormField(
                stream: registerCubit.firstNameStream,
                onChanged: (firstName) {
                  registerCubit.validateFirstName(firstName);
                },
                label: S.of(context).firstName,
                nextAction: TextInputAction.next,
                keyboardType: TextInputType.text,
              ),),
            wGap10,
            Flexible(
              child: CustomFormField(
                stream: registerCubit.lastNameStream,
                onChanged: (lastName) {
                  registerCubit.validateLastName(lastName);
                },
                label: S.of(context).lastName,
                nextAction: TextInputAction.next,
                keyboardType: TextInputType.text,
              ),),
          ],
        ),
        hGap10,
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
        ),
        hGap10,*/
        CustomFormField(
          stream: registerCubit.phoneStream,
          onChanged: (phone) {
            registerCubit.validatePhone(phone);
          },
          label: S.of(context).phoneNumber,
          nextAction: TextInputAction.next,
          keyboardType: TextInputType.number,
          preIcon: Padding(
            padding:
            EdgeInsetsDirectional.symmetric(horizontal: 10.w),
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
                    registerCubit.countryCode = code.dialCode!;
                  },
                  onInit: (code) {
                    registerCubit.countryCode = code!.dialCode!;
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
              stream: registerCubit.passStream,
              onChanged: (pass) {
                registerCubit.validatePass(pass);
              },
              label: S.of(context).password,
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
              stream: registerCubit.passConfStream,
              onChanged: (passConf) {
                registerCubit.validatePassConfirm(passConf);
              },
              label: S.of(context).passwordConfirmation,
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
      ]
    );
  }
}
