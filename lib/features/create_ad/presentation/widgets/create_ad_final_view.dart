import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/core.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../generated/l10n.dart';
import '../manager/create_ad_cubit.dart';
import '../pages/create_ad_view.dart';

class CreateAdFinalView extends StatefulWidget {
  const CreateAdFinalView({super.key});

  @override
  State<CreateAdFinalView> createState() => _CreateAdFinalViewState();
}

class _CreateAdFinalViewState extends State<CreateAdFinalView> {
  late CreateAdViewmodel viewModel;
  /*final List<String> rentDuration = ["Daily", "Monthly", "Annually"];
  List<num> facilitiesNum = [
    0,
    0,
    0,
    0,
    0,
    0,
  ];*/

  @override
  void initState() {
    super.initState();
    viewModel = CreateAdViewmodel();
  }

  @override
  Widget build(BuildContext context) {
    final createAdCubit = CreateAdCubit.get(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: Dimensions.p10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          YellowIconContainer(
            icon: AppImages.svgs.calculator.path,
            child: CustomFormField(
              stream: createAdCubit.priceStream,
              onChanged: (price) {
                createAdCubit.changePrice(price);
              },
              label: S.of(context).price,
              keyboardType: TextInputType.number,
              nextAction: TextInputAction.next,
            ),
          ),
          hGap10,
          YellowIconContainer(
            icon: AppImages.svgs.mobile.path,
            child: CustomFormField(
              stream: createAdCubit.phoneStream,
              onChanged: (phone) {
                createAdCubit.changePhone(phone);
              },
              label: S.of(context).phoneNumber,
              keyboardType: TextInputType.phone,
              nextAction: TextInputAction.done,
              preIcon: CountryCodePicker(
                initialSelection: 'IQ',
                favorite: const ['964', 'IQ'],
                onChanged: (code) {
                  createAdCubit.countryCode = code.dialCode!;
                },
                onInit: (code) {
                  createAdCubit.countryCode = code!.dialCode!;
                },
                textStyle: CustomTextStyle.kTextStyleF12,
              ),
            ),
          ),
          /*hGap10,
          YellowIconContainer(
            icon: AppImages.svgs.bed.path,
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              separatorBuilder: (context, index) => hGap10,
              itemBuilder: (context, index) {
                return Container(
                  padding: const EdgeInsetsDirectional.all(Dimensions.p10),
                  decoration: BoxDecoration(
                    color: context.customColors.primaryColor.shade100,
                    borderRadius: BorderRadius.all(
                      Radius.circular(
                        Dimensions.r10,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        CreateAdViewmodel.homeParts[index],
                        style: CustomTextStyle.kTextStyleF12.copyWith(
                          color: context.customColors.onSecondary,
                          fontWeight: Dimensions.w700Bold,
                        ),
                      ),
                      Row(
                        children: [
                          GestureDetector(
                              onTap: () {
                                setState(() {
                                  facilitiesNum[index]++;
                                });

                                Future.delayed(const Duration(seconds: 5), () {
                                  final facilityString = "${facilitiesNum[index]} ${CreateAdViewmodel.homeParts[index]}";

                                  // Remove previous entry if it exists
                                  createAdCubit.selectedFacilities.removeWhere((element) => element.contains(CreateAdViewmodel.homeParts[index]));

                                  // Add updated entry
                                  createAdCubit.selectedFacilities.add(facilityString);
                                });
                              },
                              child: Icon(
                                MdiIcons.plusBox,
                                size: 30.r,
                                color: context.customColors.secondaryColor,
                              )),
                          wGap10,
                          Text(
                            facilitiesNum[index].toString(),
                          ),
                          wGap10,
                          GestureDetector(
                            onTap: () {
                              if (facilitiesNum[index] > 0) {
                                setState(() {
                                  facilitiesNum[index]--;
                                });

                                Future.delayed(const Duration(seconds: 5), () {
                                  final facilityString = "${facilitiesNum[index]} ${CreateAdViewmodel.homeParts[index]}";

                                  // Remove previous entry
                                  createAdCubit.selectedFacilities.removeWhere((element) => element.contains(CreateAdViewmodel.homeParts[index]));

                                  // Add only if count is greater than zero
                                  if (facilitiesNum[index] > 0) {
                                    createAdCubit.selectedFacilities.add(facilityString);
                                  }
                                });
                              }
                            },
                            child: Icon(
                              MdiIcons.minusBox,
                              size: 30.r,
                              color: context.customColors.secondaryColor,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
          ),
          hGap10,
          YellowIconContainer(
            icon: AppImages.svgs.homeFacilities.path,
            child: Wrap(
              spacing: Dimensions.p10,
              runSpacing: Dimensions.p10,
              children: CreateAdViewmodel.allUtilitiesAndFacilities
                  .map(
                    (e) => GestureDetector(
                  onTap: () {
                    setState(() {
                      if (createAdCubit.selectedFacilities.contains(e)) {
                        createAdCubit.selectedFacilities.remove(e);
                      } else {
                        createAdCubit.selectedFacilities.add(e);
                      }
                    });
                  },
                  child: facilitiesContainer(
                    context,
                    e,
                    isSelected: createAdCubit.selectedFacilities.contains(e),
                  ),
                ),
              )
                  .toList(),
            ),
          ),*/
        ],
      ),
    );
  }
}

Widget facilitiesContainer(BuildContext context, String e,
    {bool isSelected = false}) {
  return Container(
    padding: EdgeInsetsDirectional.symmetric(horizontal: Dimensions.p8.w),
    decoration: BoxDecoration(
      color: isSelected
          ? context.customColors.secondaryColor
          : context.customColors.primaryColor.shade200,
      borderRadius: BorderRadius.all(
        Radius.circular(
          Dimensions.r5,
        ),
      ),
    ),
    child: Text(
      e,
      style: CustomTextStyle.kTextStyleF15.copyWith(
        color: isSelected
            ? context.customColors.onAccent
            : context.customColors.onPrimaryDark,
        fontWeight: Dimensions.w300Light,
      ),
    ),
  );
}
