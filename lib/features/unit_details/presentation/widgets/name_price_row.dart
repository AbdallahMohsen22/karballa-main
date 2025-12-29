import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';

class NamePriceRow extends StatelessWidget {
  final String name;
  final double price;

  const NamePriceRow({
    required this.name,
    required this.price,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: CustomTextStyle.kTextStyleF25.copyWith(
                  color: context.customColors.onSecondary,
                ),
              ),
              /*ValueListenableBuilder(
                valueListenable: sellOrRent,
                builder: (context, value, _) {
                  return Row(
                    children: [
                      GestureDetector(
                        onTap: () => sellOrRent.value = 0,
                        child: ,
                      ),
                      wGap10,
                      GestureDetector(
                        onTap: () => sellOrRent.value = 1,
                        child: Container(
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: Dimensions.p24.w,
                            vertical: Dimensions.p17Half.h,
                          ),
                          decoration: BoxDecoration(
                            color: value == 1
                                ? context.customColors.secondaryColor
                                : context.customColors.primaryColor,
                            borderRadius: BorderRadius.all(
                              Radius.circular(
                                Dimensions.r20,
                              ),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              S.of(context).rent,
                              style: CustomTextStyle.kTextStyleF10.copyWith(
                                color: value == 1
                                    ? context.customColors.onPrimary
                                    : context.customColors.onSecondary,
                                fontWeight: Dimensions.w700Bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),*/
              Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: Dimensions.p24.w,
                  vertical: Dimensions.p17Half.h,
                ),
                decoration: BoxDecoration(
                  color: context.customColors.secondaryColor,
                  borderRadius: BorderRadius.all(
                    Radius.circular(
                      Dimensions.r20,
                    ),
                  ),
                ),
                child: Text(
                  S.of(context).sell,
                  style: CustomTextStyle.kTextStyleF10.copyWith(
                    color: context.customColors.onPrimary,
                    fontWeight: Dimensions.w700Bold,
                  ),
                ),
              )
            ],
          ),
        ),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                shortCurrencyFormat(S.of(context).iqd, S.of(context).iqd, "ar_IQ", price),
                style: CustomTextStyle.kTextStyleF25.copyWith(
                  color: context.customColors.onSecondary,
                ),
              ),
              /*Text(
                S.of(context).perMonth,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  color: context.customColors.onPrimarySubtitle,
                  fontWeight: Dimensions.w700Bold,
                ),
              ),*/
            ],
          ),
        ),
      ],
    );
  }
}
