import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/core.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../generated/l10n.dart';
import '../../../main/home/domain/entities/regions_entity.dart';
import '../../../main/home/presentation/manager/regions/regions_cubit.dart';
import '../manager/create_ad_cubit.dart';

class CreateAdFirstView extends StatefulWidget {
  const CreateAdFirstView({super.key});

  @override
  State<CreateAdFirstView> createState() => _CreateAdFirstViewState();
}

class _CreateAdFirstViewState extends State<CreateAdFirstView> {
  @override
  Widget build(BuildContext context) {
    final createAdCubit = CreateAdCubit.get(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: Dimensions.p10),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: context.customColors.accentColor,
              border: Border.all(
                color: context.customColors.accentColor,
              ),
              borderRadius: BorderRadius.all(
                Radius.circular(
                  Dimensions.r5,
                ),
              ),
            ),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.all(Dimensions.p8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset(
                        AppImages.svgs.description.path,
                        height: 20.h,
                        width: 20.w,
                      ),
                      ValueListenableBuilder(
                        valueListenable: createAdCubit.charsCountNotifier,
                        builder: (context, value, _) {
                          return Text(
                            "$value",
                            style: CustomTextStyle.kTextStyleF12,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsetsDirectional.all(Dimensions.p8),
                    decoration: BoxDecoration(
                      color: context.customColors.primaryColor,
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          Dimensions.r5,
                        ),
                      ),
                    ),
                    child: CustomFormField(
                      stream: createAdCubit.propertyDescriptionStream,
                      onChanged: (description) {
                        createAdCubit.changePropertyDescription(description);
                      },
                      label: S.of(context).propertyDescription,
                      keyboardType: TextInputType.text,
                      nextAction: TextInputAction.done,
                      maxLines: null,
                      maxLength: 350,
                    ),
                  ),
                ),
              ],
            ),
          ),
          hGap10,
          /*YellowIconContainer(
            icon: AppImages.svgs.pin.path,
            child: GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: context.read<CreateAdCubit>(),
                    child: const MapView(),
                  ),
                ),
              ),
              child: ValueListenableBuilder(
                valueListenable: createAdCubit.addressNotifier,
                builder: (BuildContext context, value, _) {
                  return Text(
                    createAdCubit.address == null ? S.of(context).selectArea : value,
                    style: CustomTextStyle.kTextStyleF15,
                  );
                },
              ),
            ),
          ),*/
          _buildRegions(createAdCubit.selectedRegion, createAdCubit.selectedRegionId),
        ],
      ),
    );
  }


  Widget _buildRegions(ValueNotifier<String> selectedRegion,
      ValueNotifier<num> selectedRegionId) {
    final cubit = RegionsCubit.get(context);
    return BlocBuilder<RegionsCubit, RegionsStates>(
      builder: (context, state) {
        return state.maybeWhen(
          success: (state) {
            return YellowIconContainer(
              icon: AppImages.svgs.pin.path,
              child: Container(
                width: context.queryWidth,
                // padding: const EdgeInsetsDirectional.all(Dimensions.p8),
                decoration: BoxDecoration(
                  color: context.customColors.primaryColor.shade200,
                  borderRadius: BorderRadius.all(
                    Radius.circular(
                      Dimensions.r5,
                    ),
                  ),
                ),
                child: Center(
                  child: DropdownButtonFormField2<RegionDataEntity>(
                    isExpanded: true,
                    isDense: false,
                    value: cubit.selectedRegion,
                    decoration: InputDecoration(
                      hintStyle: const TextStyle(
                        color: Colors.black,
                      ),
                      hintText: S.current.selectArea, // Label for the TextFormField
                    ),
                    hint: Text(
                      S.current.selectArea,
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.black
                      ),
                    ),
                    items: state.data!
                        .map(
                          (item) => DropdownMenuItem<RegionDataEntity>(
                        value: item,
                        child: Text(
                          isEnglish()
                              ? item.nameEn!
                              : item.nameAr!,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    )
                        .toList(),
                    onChanged: (region) {
                      setState(() {
                        cubit.selectedRegion = region;
                        selectedRegionId.value=region!.id!;
                      });
                    },
                    onSaved: (region) {
                      setState(() {
                        cubit.selectedRegion = region;
                        selectedRegionId.value=region!.id!;
                      });
                    },
                    // iconStyleData: const IconStyleData(
                    //   icon: Visibility(
                    //     visible: false,
                    //     child: Icon(Icons.arrow_downward),
                    //   ),
                    // ),
                    dropdownStyleData: DropdownStyleData(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    menuItemStyleData: const MenuItemStyleData(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      height: 30,
                    ),
                    dropdownSearchData: DropdownSearchData(
                      searchController: cubit.searchController,
                      searchInnerWidgetHeight: 50,
                      searchInnerWidget: Container(
                        height: 50,
                        padding: const EdgeInsets.only(
                          top: 8,
                          bottom: 4,
                          right: 8,
                          left: 8,
                        ),
                        child: TextFormField(
                          expands: true,
                          maxLines: null,
                          controller: cubit.searchController,
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 8,
                            ),
                            hintText: S.current.search,
                            hintStyle: const TextStyle(fontSize: 12),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                      searchMatchFn: (item, searchValue) {
                        return isEnglish()
                            ? item.value!.nameEn!
                            .toString()
                            .toUpperCase()
                            .contains(searchValue.toUpperCase())
                            : item.value!.nameAr!
                            .toString()
                            .toUpperCase()
                            .contains(searchValue.toUpperCase());
                      },
                    ),
                    onMenuStateChange: (isOpen) {
                      if (!isOpen) {
                        cubit.searchController.clear();
                      }
                    },
                  ),
                ),
              ),
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
