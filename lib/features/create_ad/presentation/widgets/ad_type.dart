import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../../../settings/contact_us/presentation/manager/contact_us_cubit.dart';
import '../manager/create_ad_cubit.dart';

class AdType extends StatelessWidget {
  const AdType({super.key});

  @override
  Widget build(BuildContext context) {
    final createAdCubit = CreateAdCubit.get(context);
    return BlocProvider(
      create: (context) => di<ContactUsCubit>()..getContactData(),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: Dimensions.p20,
          vertical: Dimensions.p10,
        ),
        child: Column(
          children: [
            Text(
              S.of(context).selectTheTypeOfAdYouWantToAdd,
              style: CustomTextStyle.kTextStyleF16,
            ),
            hGap20,
            ValueListenableBuilder(
              valueListenable: createAdCubit.adType,
              builder: (context, value, child) {
                return Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => createAdCubit.adType.value = "normal",
                        child: Container(
                          padding: const EdgeInsetsDirectional.symmetric(
                            horizontal: Dimensions.p8,
                            vertical: Dimensions.p16,
                          ),
                          decoration: BoxDecoration(
                            color: context.customColors.primaryColor.shade100,
                            borderRadius: BorderRadius.all(
                              Radius.circular(
                                Dimensions.r20,
                              ),
                            ),
                            border: Border.all(
                                color: createAdCubit.adType.value == "normal"
                                    ? context.customColors.accentColor
                                    : Colors.transparent),
                          ),
                          child: Text(
                            S.of(context).normalAd,
                            style: CustomTextStyle.kTextStyleF17.copyWith(
                              fontWeight: Dimensions.w700Bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                    wGap10,
                    BlocListener<ContactUsCubit, ContactUsStates>(
                      listener: (context, state) {
                        state.maybeWhen(
                          success: (state) {
                            createAdCubit.whatsappNumber =
                                state.contactData?.whatsappNumber ??
                                    "+1234567890";
                          },
                          orElse: () {},
                        );
                      },
                      child: Expanded(
                        child: GestureDetector(
                          onTap: () => createAdCubit.adType.value = "featured",
                          child: Container(
                            padding: const EdgeInsetsDirectional.symmetric(
                              horizontal: Dimensions.p8,
                              vertical: Dimensions.p16,
                            ),
                            decoration: BoxDecoration(
                                color:
                                    context.customColors.primaryColor.shade100,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(
                                    Dimensions.r20,
                                  ),
                                ),
                                border: Border.all(
                                    color:
                                        createAdCubit.adType.value == "featured"
                                            ? context.customColors.accentColor
                                            : Colors.transparent)),
                            child: Text(
                              S.of(context).featuredAd,
                              style: CustomTextStyle.kTextStyleF17.copyWith(
                                fontWeight: Dimensions.w700Bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
