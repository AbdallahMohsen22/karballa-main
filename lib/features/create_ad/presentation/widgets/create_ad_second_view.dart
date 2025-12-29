import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/core.dart';
import '../../../../gen/assets.gen.dart';
import '../../../main/home/presentation/manager/categories/categories_cubit.dart';
import '../../../main/home/presentation/manager/product_rent_types/product_rent_types_cubit.dart';
import '../manager/create_ad_cubit.dart';
import '../manager/ownership_types/ownership_types_cubit.dart';

class CreateAdSecondView extends StatefulWidget {
  const CreateAdSecondView({super.key});

  @override
  State<CreateAdSecondView> createState() => _CreateAdSecondViewState();
}

class _CreateAdSecondViewState extends State<CreateAdSecondView> {
  @override
  Widget build(BuildContext context) {
    final selectedType = ValueNotifier<num>(1);
    final createAdCubit = CreateAdCubit.get(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: Dimensions.p10),
      child: Column(
        children: [
          YellowIconContainer(
            icon: AppImages.svgs.buildings.path,
            child: BlocConsumer<CategoriesCubit, CategoriesStates>(
              listener: (context, state) {
                state.maybeWhen(
                  success: (state, currentPage, hasReachedMax) {
                    if (state.success == true) {
                      selectedType.value =
                          state.data!.categoryList!.first.id ?? 1;
                    }
                  },
                  orElse: () {},
                );
              },
              builder: (context, state) {
                return state.maybeWhen(
                  loading: () => const StateLoadingWidget(),
                  error: (failure) => StateErrorWidget(failure: failure),
                  success: (categories, currentPage, hasReachedMax) {
                    return ValueListenableBuilder(
                      valueListenable: selectedType,
                      builder: (context, value, _) {
                        return Wrap(
                          spacing: Dimensions.p10,
                          runSpacing: Dimensions.p10,
                          children: categories.data!.categoryList!
                              .map(
                                (e) => GestureDetector(
                                  onTap: () {
                                    selectedType.value = e.id ?? 1;
                                    createAdCubit.propertyCategoryId =
                                        e.id ?? 1;
                                  },
                                  child: _buildCategoryItem(
                                    context,
                                    e.nameEn ?? "",
                                    e.nameAr ?? "",
                                    isSelected: value == e.id,
                                  ),
                                ),
                              )
                              .toList(),
                        );
                      },
                    );
                  },
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
          ),
          hGap10,
          _buildRentTypeContainer(),
          hGap10,
          _buildOwnershipTypesContainer(),
        ],
      ),
    );
  }

  Widget _buildRentTypeContainer() {
    final createAdCubit = CreateAdCubit.get(context);
    return YellowIconContainer(
      icon: AppImages.svgs.ownership.path,
      child: BlocBuilder<ProductRentTypesCubit, ProductRentTypesStates>(
       /* listener: (context, state) {
          state.maybeWhen(
            success: (state) {
              if (state.success == true) {
                createAdCubit.selectedOwnershipType.value =
                    state.data!.first.id ?? 1;
              }
            },
            orElse: () {},
          );
        },*/
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const StateLoadingWidget(),
            error: (failure) => StateErrorWidget(failure: failure),
            success: (categories) {
              return ValueListenableBuilder(
                valueListenable: createAdCubit.selectedRentType,
                builder: (context, value, _) {
                  return Wrap(
                    spacing: Dimensions.p10,
                    runSpacing: Dimensions.p10,
                    children: categories.data!
                        .map(
                          (e) => GestureDetector(
                            onTap: () {
                              createAdCubit.selectedRentType.value = e.id ?? 1;
                            },
                            child: _buildCategoryItem(
                              context,
                              e.nameEn ?? "",
                              e.nameAr ?? "",
                              isSelected: value == e.id ? true : false,
                            ),
                          ),
                        )
                        .toList(),
                  );
                },
              );
            },
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  Widget _buildOwnershipTypesContainer() {
    final createAdCubit = CreateAdCubit.get(context);
    return YellowIconContainer(
      icon: AppImages.svgs.ownership.path,
      child: BlocConsumer<OwnershipTypesCubit, OwnershipTypesStates>(
        listener: (context, state) {
          state.maybeWhen(
            success: (state) {
              // if (state.success == true) {
              //   createAdCubit.selectedOwnershipType.value =
              //       state.data!.first.id ?? 1;
              // }
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const StateLoadingWidget(),
            error: (failure) => StateErrorWidget(failure: failure),
            success: (categories) {
              return ValueListenableBuilder(
                valueListenable: createAdCubit.selectedOwnershipType,
                builder: (context, value, _) {
                  return Wrap(
                    spacing: Dimensions.p10,
                    runSpacing: Dimensions.p10,
                    children: categories.data!
                        .map(
                          (e) => GestureDetector(
                            onTap: () {
                              createAdCubit.selectedOwnershipType.value =
                                  e.id ?? 1;
                            },
                            child: _buildCategoryItem(
                              context,
                              e.nameEn ?? "",
                              e.nameAr ?? "",
                              isSelected: value == e.id ? true : false,
                            ),
                          ),
                        )
                        .toList(),
                  );
                },
              );
            },
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

Widget _buildCategoryItem(BuildContext context, String nameEn, String nameAr,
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
      isEnglish() ? nameEn : nameAr,
      style: CustomTextStyle.kTextStyleF15.copyWith(
        color: isSelected
            ? context.customColors.onAccent
            : context.customColors.onPrimaryDark,
        fontWeight: Dimensions.w300Light,
      ),
    ),
  );
}

