import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../manager/about_us_cubit.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            BlocBuilder<AboutUsCubit, AboutUsStates>(
              builder: (context, state) {
                return state.maybeWhen(
                  loading: () {
                    return Skeletonizer(
                      child: Text("Lorem ipsum dolor sit amit",
                          style: CustomTextStyle.kTextStyleF18.copyWith(
                            color: context.customColors.onSecondary,
                            fontWeight: Dimensions.w300Light,
                          )
                      ),
                    );
                  },
                  error: (failure) => StateErrorWidget(failure: failure),
                  success: (aboutUsData) {
                    return Padding(
                      padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          hGap120,
                          Text(aboutUsData.data!.descriptionAr ?? "",
                              style: CustomTextStyle.kTextStyleF18.copyWith(
                                color: context.customColors.onSecondary,
                                fontWeight: Dimensions.w300Light,
                              )
                          ),
                        ],
                      ),
                    );
                  },
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
            CustomAppBar(
              title: S.of(context).aboutUs,
              onTap: () => context.pop(null),
            ),
          ],
        ),
      ),
    );
  }
}
