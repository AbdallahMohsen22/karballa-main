import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:karballa/features/create_ad/presentation/widgets/create_ad_second_view.dart';
import 'package:toastification/toastification.dart';

import '../../../../core/core.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/create_ad_model.dart';
import '../manager/create_ad_cubit.dart';
import '../widgets/ad_type.dart';
import '../widgets/create_ad_final_view.dart';
import '../widgets/create_ad_first_view.dart';
import '../widgets/create_ad_third_view.dart';
import '../widgets/terms_of_addition_row.dart';

part '../manager/create_ad_viewmodel.dart';

class CreateAdView extends StatelessWidget {
  const CreateAdView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = CreateAdViewmodel();
    final createAdCubit = CreateAdCubit.get(context);
    return BlocConsumer<CreateAdCubit, CreateAdStates>(
      listener: viewModel.handleCreateAdStates,
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: Dimensions.p20,
                    vertical: Dimensions.p10,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        hGap120,
                        const TermsOfAdditionRow(),
                        hGap20,
                        const CreateAdFirstView(),
                        const CreateAdSecondView(),
                        const CreateAdThirdView(),
                        const CreateAdFinalView(),
                        const AdType(),
                        // const Spacer(),
                        ValueListenableBuilder(
                          valueListenable: createAdCubit.adType,
                          builder: (context, value, _) {
                            return value == "featured"
                                ? CustomBtn(
                                    stream: Stream.value(true),
                                    condition: true,
                                    label: S.of(context).confirm,
                                    onPressed: () => IntentUtils.openBrowserURL(
                                        url:
                                            "https://wa.me/${createAdCubit.whatsappNumber}"),
                                  )
                                : CustomBtn(
                                    stream: createAdCubit.isFormValidStream,
                                    condition: state is! Loading,
                                    label: S.of(context).confirm,
                                    onPressed: viewModel.completeAd(context),
                                  );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                CustomAppBar(
                  title: S.of(context).addAnAd,
                  onTap: () => context.pop(null),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget finishBottomSheet(BuildContext context) {
  return Padding(
    padding: const EdgeInsetsDirectional.all(Dimensions.p16),
    child: Column(
      children: [
        SvgPicture.asset(
          AppImages.svgs.success.path,
        ),
        hGap10,
        Text(
          S.of(context).yourPropertyHasBeenSuccessfullyAdded,
          style: CustomTextStyle.kTextStyleF25,
          textAlign: TextAlign.center,
        ),
        const Spacer(),
        Row(
          children: [
            Expanded(
              child: CustomBtn(
                stream: Stream.value(true),
                condition: true,
                label: S.of(context).finish,
                onPressed: () => context.pushNamed(homePageRoute),
              ),
            ),
            wGap10,
            Expanded(
              child: CustomBtn(
                stream: Stream.value(true),
                condition: true,
                label: S.of(context).addMore,
                onPressed: () => context.pop(null),
                btnStyle: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: context.customColors.primaryColor.shade400,
                    ),
                    borderRadius: BorderRadius.circular(
                      Dimensions.r20,
                    ),
                  ),
                  backgroundColor: context.customColors.primaryColor.shade400,
                  foregroundColor: context.customColors.onSecondary,
                  textStyle: CustomTextStyle.kBtnTextStyle.copyWith(
                    color: context.customColors.onSecondary,
                  ),
                ),
              ),
            ),
          ],
        )
      ],
    ),
  );
}
