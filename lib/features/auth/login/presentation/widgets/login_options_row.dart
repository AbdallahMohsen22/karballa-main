import 'package:flutter/material.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';

/// LoginOptionsRow widget.
class LoginOptionsRow extends StatelessWidget {
  const LoginOptionsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> rememberMe = ValueNotifier(false);
    // final loginCubit = LoginCubit.get(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            ValueListenableBuilder(
              valueListenable: rememberMe,
              builder: (context, value, _) => Checkbox(
                value: rememberMe.value,
                onChanged: (value) {
                  rememberMe.value = value ?? false;
                  // loginCubit.rememberMe = value ?? false;
                },
                activeColor: context.customColors.onAccent,
              ),
            ),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: context.queryWidth / 3),
              child: Text(
                S.of(context).rememberMe,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  fontWeight: Dimensions.w300Light,
                  color: context.customColors.onSecondary,
                  overflow: TextOverflow.visible,

                ),
                softWrap: true,
              ),
            ),
          ],
        ),
        TextButton(
          onPressed: () => context.pushNamed(forgotPassPageRoute),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: context.queryWidth / 3),
            child: Text(
              S.of(context).forgotPassword,
              style: CustomTextStyle.kTextStyleF14.copyWith(
                fontWeight: Dimensions.w300Light,
                color: context.customColors.onSecondary,
                overflow: TextOverflow.visible,
              ),
              softWrap: true,
            ),
          ),
        ),
      ],
    );
  }
}
