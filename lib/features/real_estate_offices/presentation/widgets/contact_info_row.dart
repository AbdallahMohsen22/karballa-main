import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';

class ContactInfoRow extends StatelessWidget {
  final String phone;
  final String whatsapp;

  const ContactInfoRow(
      {required this.phone, required this.whatsapp, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => IntentUtils.makePhoneCall(phone),
            child: Container(
              padding: const EdgeInsetsDirectional.all(Dimensions.p16),
              decoration: BoxDecoration(
                color: context.customColors.accentColor,
                borderRadius: BorderRadius.all(
                  Radius.circular(
                    Dimensions.r20,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    MdiIcons.phoneOutline,
                    size: 20.r,
                    color: context.customColors.primaryColor,
                  ),
                  wGap10,
                  Text(
                    S.of(context).call,
                    style: CustomTextStyle.kTextStyleF12.copyWith(
                      color: context.customColors.onPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        wGap10,
        Expanded(
          child: GestureDetector(
            onTap: () => IntentUtils.openBrowserURL(url: "https://wa.me/$whatsapp"),
            child: Container(
              padding: const EdgeInsetsDirectional.all(Dimensions.p16),
              decoration: BoxDecoration(
                color: context.customColors.primaryColor.shade100,
                borderRadius: BorderRadius.all(
                  Radius.circular(
                    Dimensions.r20,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    MdiIcons.whatsapp,
                    size: 20.r,
                    color: Colors.black,
                  ),
                  wGap10,
                  Text(S.of(context).whatsapp, style: CustomTextStyle.kTextStyleF12),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
