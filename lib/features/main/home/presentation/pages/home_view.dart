import 'package:app_version_update/app_version_update.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:karballa/features/main/home/data/models/product_types/product_types_model.dart';
import 'package:karballa/features/main/home/domain/entities/product_types_entity.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';
import '../../../../featured_ads/presentation/manager/featured_ads_cubit.dart';
import '../../../../settings/social_media/presentation/manager/social_media_cubit.dart';
import '../../data/models/categories/categories_model.dart';
import '../../domain/entities/categories_entity.dart';
import '../../domain/entities/regions_entity.dart';
import '../manager/categories/categories_cubit.dart';
import '../manager/product_rent_types/product_rent_types_cubit.dart';
import '../manager/regions/regions_cubit.dart';
import '../manager/unit/unit_cubit.dart';
import '../widgets/category_container.dart';
import '../widgets/home_drawer.dart';
import '../widgets/home_header.dart';
import '../widgets/type_container.dart';
import '../widgets/unit_container.dart';

import '../widgets/update_app_screen.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  Future<void> verifyVersion(BuildContext context) async {
    logI("Verifying app version...");
    await AppVersionUpdate.checkForUpdates(
      appleId: '6742713156',
      playStoreId: 'com.coddiv.karballa',
    ).then((result) async {
      logI(
          "Update check result: canUpdate=${result.canUpdate}, storeVersion=${result.storeVersion}");
      if (result.canUpdate!) {
        logW("New version available! Showing update screen...");
        await AppVersionUpdate.showPageUpdate(
          context: context,
          appVersionResult: result,
          mandatory: true,
          page: UpdateAppScreen(result: result),
        );
      } else {
        logI("App is up to date.");
      }
    }).catchError((error) {
      logE("Error checking for updates: $error");
    });
  }

  List<UnitDetailsEntity> filteredUnits = [];
  @override
  void initState() {
    super.initState();
    verifyVersion(context);
    scrollController.addListener(scrollListener);
  }

  int nextPage = 1;
  bool isLoading = false;
  bool isEnd = false;
  final selectedType = ValueNotifier<num>(-1);
  final selectedCategory = ValueNotifier<num>(-1);
  final selectedRegionId = ValueNotifier<num>(-1);

  ScrollController scrollController = ScrollController();
  Future<void> scrollListener() async {
    final currentPositions = scrollController.position.pixels;
    final maxScrollLength = scrollController.position.maxScrollExtent;
    if (currentPositions >= 0.7 * maxScrollLength) {
      if (!isLoading && !isEnd) {
        isLoading = true;
        if (selectedCategory.value == -1) {
          await context.read<UnitCubit>().getCategoryProducts(
                page: ++nextPage,
              );
        } else {
          await context.read<UnitCubit>().getCategoryProducts(
              page: ++nextPage,
              categoryId: selectedCategory.value,
              regionId: selectedRegionId.value,
              typeId: selectedType.value);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedRegion = ValueNotifier(S.of(context).region);
    final unitsKey = GlobalKey();
    return BlocListener<SocialMediaCubit, SocialMediaStates>(
      listener: (context, state) {
        state.maybeWhen(
          success: (state) {
            AppVars.socialMediaLinks = state;
          },
          orElse: () {},
        );
      },
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (shouldClose, value) async {
          shouldClose = await showDialog<bool>(
                context: context,
                builder: (context) => DefaultAlertDialog(
                  title: S.of(context).areYouSureYouWantToCloseTheApp,
                  btn1: S.of(context).yes,
                  btn2: S.of(context).no,
                  onPressed1: () {
                    context.pop(true);
                    SystemNavigator.pop();
                  },
                  onPressed2: () => context.pop(false),
                ),
              ) ??
              false;
        },
        child: Scaffold(
          key: scaffoldKey,
          drawer: const HomeDrawer(),
          body: SafeArea(
            top: false,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Column(
                  children: [
                    HomeHeader(
                      scaffoldKey: scaffoldKey,
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        controller: scrollController,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsetsDirectional.all(
                                  Dimensions.p16),
                              child: Column(
                                children: [
                                  _buildFeaturedAds(),
                                  hGap20,
                                  _buildTypes(context, selectedType),
                                  /* hGap20,
                                  _buildRegions(selectedRegion, selectedRegionId),*/
                                  hGap20,
                                  _buildCategories(context, selectedCategory),
                                  hGap20,
                                  _buildRegions(
                                      selectedRegion, selectedRegionId),
                                  // _buildSearchBar(),
                                  hGap20,
                                  _buildSearchBtn(context, key: unitsKey),
                                  hGap30,
                                  // Image.asset(
                                  //   AppImages.images.estatesBg.path,
                                  // ),
                                  _buildUnits(
                                      context, selectedType, selectedRegionId,
                                      key: unitsKey),
                                ],
                              ),
                            ),
                            hGap100,
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: Dimensions.p16, vertical: Dimensions.p32),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (AppVars.isLoggedIn) {
                            context.pushNamed(residentialComplexesPageRoute);
                          } else {
                            context.pushNamed(
                              loginPageRoute,
                            );
                          }
                        },
                        child: Container(
                          padding:
                              const EdgeInsetsDirectional.all(Dimensions.p8),
                          decoration: BoxDecoration(
                            color: context.customColors.accentColor,
                            borderRadius: BorderRadius.all(
                              Radius.circular(
                                Dimensions.r5,
                              ),
                            ),
                          ),
                          child: Text(
                            S.of(context).residentialComplexes,
                            style: CustomTextStyle.kTextStyleF16.copyWith(
                              color: context.customColors.onSecondary,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Scrollable.ensureVisible(
                            unitsKey.currentContext!,
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: SvgPicture.asset(
                          AppImages.svgs.scroll.path,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (AppVars.isLoggedIn) {
                            context.pushNamed(realEstateOfficesPageRoute);
                          } else {
                            context.pushNamed(
                              loginPageRoute,
                            );
                          }
                        },
                        child: Container(
                          padding:
                              const EdgeInsetsDirectional.all(Dimensions.p8),
                          decoration: BoxDecoration(
                            color: context.customColors.accentColor,
                            borderRadius: BorderRadius.all(
                              Radius.circular(
                                Dimensions.r5,
                              ),
                            ),
                          ),
                          child: Text(
                            S.of(context).realEstateOffices,
                            style: CustomTextStyle.kTextStyleF16.copyWith(
                              color: context.customColors.onSecondary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedAds() {
    return BlocBuilder<FeaturedAdsCubit, FeaturedAdsStates>(
      builder: (context, state) {
        return state.maybeWhen(
          loading: () {
            return CarouselSlider(
              options: CarouselOptions(height: 178.0),
              items: [1, 2, 3, 4, 5].map((i) {
                return Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: Dimensions.p8),
                  child: Builder(
                    builder: (BuildContext context) {
                      return Skeletonizer(
                        child: ClipRRect(
                          borderRadius: BorderRadius.all(
                            Radius.circular(
                              Dimensions.r8,
                            ),
                          ),
                          child: GestureDetector(
                            onTap: () {},
                            child: Image.asset(
                              AppImages.images.placeholder.path,
                              height: 178.h,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }).toList(),
            );
          },
          success: (featuredAds, currentPage, hasReachedMax) {
            return CarouselSlider(
              options: CarouselOptions(
                height: 178.0,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
              ),
              items: featuredAds.data?.unitDetails?.map((i) {
                return Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: Dimensions.p8),
                  child: Builder(
                    builder: (BuildContext context) {
                      return ClipRRect(
                        borderRadius: BorderRadius.all(
                          Radius.circular(
                            Dimensions.r8,
                          ),
                        ),
                        child: GestureDetector(
                          onTap: () {
                            IntentUtils.openBrowserURL(url: i.videoUrl ?? "");
                            logI("videoUrl: ${i.videoUrl}");
                          },
                          child: CachedNetworkImageWrapper(
                            imageUrl: i.images!.isNotEmpty
                                ? "${ApiConstants.imageUrl}${i.images?[0].path ?? ""}"
                                : "",
                            height: 178.h,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                );
              }).toList(),
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildTypes(BuildContext context, ValueNotifier<num> selectedType) {
    final unitCubit = UnitCubit.get(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              S.of(context).scrollForMore,
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: context.customColors.onAccent,
                fontWeight: Dimensions.w700Bold,
              ),
            ),
            wGap10,
            Icon(
              isEnglish() ? MdiIcons.arrowRight : MdiIcons.arrowLeft,
              color: context.customColors.accentColor,
            ),
          ],
        ),
        hGap5,
        BlocConsumer<ProductRentTypesCubit, ProductRentTypesStates>(
          listener: (context, state) {
            final productRentTypesCubit = ProductRentTypesCubit.get(context);
            state.maybeWhen(
              orElse: () {},
              success: (productTypes) {
                productRentTypesCubit.productTypes = productTypes.data;
                productRentTypesCubit.productTypes!.insert(
                    0,
                    const ProductTypeDataModel(
                        id: -1, nameAr: "الكل", nameEn: "All"));
              },
            );
          },
          builder: (context, state) {
            return state.maybeWhen(
              loading: () {
                return SizedBox(
                  height: 50.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: UnitTypes.values.length,
                    itemBuilder: (context, index) {
                      return const Padding(
                        padding: EdgeInsetsDirectional.symmetric(
                            horizontal: Dimensions.p8),
                        child: TypeContainer(
                          type: ProductTypeDataEntity(
                            id: 0,
                            nameEn: "",
                            nameAr: "",
                          ),
                          isSelected: false,
                        ),
                      );
                    },
                  ),
                );
              },
              success: (productTypes) {
                return productTypes.data!.isNotEmpty
                    ? ValueListenableBuilder(
                        valueListenable: selectedType,
                        builder: (context, value, _) {
                          return SizedBox(
                            height: 50.h,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: UnitTypes.values.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding:
                                      const EdgeInsetsDirectional.symmetric(
                                          horizontal: Dimensions.p8),
                                  child: GestureDetector(
                                    onTap: () {
                                      // productRentTypesCubit.productTypes
                                      selectedType.value =
                                          productTypes.data![index].id ?? 1;
                                      unitCubit.getCategoryProducts(
                                          categoryId: selectedCategory.value,
                                          page: 1,
                                          regionId: selectedRegionId.value,
                                          typeId: selectedType.value);
                                    },
                                    child: TypeContainer(
                                      type: productTypes.data![index],
                                      isSelected: selectedType.value ==
                                          productTypes.data![index].id,
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      )
                    : Padding(
                        padding: const EdgeInsetsDirectional.symmetric(
                            vertical: Dimensions.p10),
                        child: Center(
                          child: Text(
                            "No rent types available",
                            style: CustomTextStyle.kTextStyleF20,
                          ),
                        ),
                      );
              },
              error: (failure) => StateErrorWidget(failure: failure),
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRegions(ValueNotifier<String> selectedRegion,
      ValueNotifier<num> selectedRegionId) {
    final cubit = context.read<RegionsCubit>();
    final unitCubit = UnitCubit.get(context);
    return BlocBuilder<RegionsCubit, RegionsStates>(
      builder: (context, state) {
        return state.maybeWhen(
          success: (state) {
            return ValueListenableBuilder(
              valueListenable: selectedRegionId,
              builder: (context, value, _) {
                logI(selectedRegionId.value);
                return YellowIconContainer(
                  icon: AppImages.svgs.pin.path,
                  child: DropdownButtonFormField2<RegionDataEntity>(
                    isExpanded: true,
                    isDense: false,
                    value: cubit.selectedRegion,
                    decoration: InputDecoration(
                      hintStyle: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                      hintText:
                          S.current.selectArea, // Label for the TextFormField
                    ),
                    hint: Text(
                      S.current.selectArea,
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.black),
                    ),
                    items: state.data!
                        .map(
                          (item) => DropdownMenuItem<RegionDataEntity>(
                            value: item,
                            child: Text(
                              isEnglish() ? item.nameEn! : item.nameAr!,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (region) {
                      cubit
                        ..selectedRegion = region
                        ..selectedRegionId = region!.id!;
                      selectedRegion.value = region.nameEn!;
                      selectedRegionId.value = region.id!;
                      unitCubit.getCategoryProducts(
                          categoryId: selectedCategory.value,
                          page: 1,
                          regionId: selectedRegionId.value,
                          typeId: selectedType.value);
                    },
                    onSaved: (region) {
                      setState(() {
                        cubit
                          ..selectedRegion = region
                          ..selectedRegionId = region!.id!;
                        selectedRegion.value = region.nameEn!;
                        selectedRegionId.value = region.id!;
                      });
                    },
                    // iconStyleData: const IconStyleData(
                    //   icon: Visibility(
                    //     visible: false,
                    //     child: Icon(Icons.arrow_downward),
                    //   ),
                    // ),
                    dropdownStyleData: DropdownStyleData(
                      padding: EdgeInsets.zero,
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
                );
              },
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildCategories(
      BuildContext context, ValueNotifier<num> selectedCategory) {
    final unitCubit = UnitCubit.get(context);
    return YellowIconContainer(
      icon: AppImages.svgs.buildings.path,
      child: BlocConsumer<CategoriesCubit, CategoriesStates>(
        listener: (context, state) {
          final cubit = CategoriesCubit.get(context);
          state.maybeWhen(
              orElse: () {},
              success: (categories, currentPage, hasReachedMax) {
                cubit.categoriesList = categories.data!.categoryList!;
                cubit.categoriesList.insert(
                  0,
                  const CategoryDetailsModel(
                    id: -1,
                    nameAr: "الكل",
                    nameEn: "all",
                    image: "",
                    descriptionAr: "",
                    descriptionEn: "",
                  ),
                );
              });
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: () {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ...List.generate(
                      12,
                      (index) => const Skeletonizer(
                        child: CategoryContainer(
                          categoryDetails: CategoryDetailsEntity(
                            image: "",
                            nameAr: "",
                            nameEn: "",
                            id: 0,
                            descriptionAr: "",
                            descriptionEn: "",
                          ),
                          isSelected: false,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            success: (categories, currentPage, hasReachedMax) {
              return ValueListenableBuilder(
                valueListenable: selectedCategory,
                builder: (context, value, _) {
                  return Wrap(
                    spacing: Dimensions.p10,
                    runSpacing: Dimensions.p10,
                    children: categories.data!.categoryList!.map(
                      (e) {
                        return GestureDetector(
                          onTap: () {
                            selectedCategory.value = e.id ?? 1;
                            isEnd = false;
                            nextPage = 1;
                            unitCubit.getCategoryProducts(
                                categoryId: e.id ?? 1,
                                page: 1,
                                regionId: selectedRegionId.value,
                                typeId: selectedType.value);
                          },
                          child: CategoryContainer(
                            categoryDetails: e,
                            isSelected:
                                selectedCategory.value == e.id ? true : false,
                          ),
                        );
                      },
                    ).toList(),
                  );
                },
              );
            },
            error: (failure) => StateErrorWidget(failure: failure),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  Widget _buildSearchBtn(BuildContext context, {required GlobalKey key}) {
    // final searchCubit = SearchCubit.get(context);
    return CustomBtn(
      stream: Stream.value(true),
      condition: true,
      label: S.of(context).searchNow,
      onPressed: () {
        if (AppVars.isLoggedIn) {
          Scrollable.ensureVisible(
            key.currentContext!,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
          /*if (searchCubit.searchCtrl.valueOrNull != null) {
            searchCubit.searchProperty(
              SearchModel(
                categoryName: searchCubit.searchCtrl.valueOrNull ?? "",
              ),
            );
          } else {
            Scrollable.ensureVisible(
              key.currentContext!,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          }*/
        } else {
          context.pushNamed(
            loginPageRoute,
          );
        }
      },
    );
  }

  Widget _buildUnits(BuildContext context, ValueNotifier<num> selectedType,
      ValueNotifier<num> selectedRegionId,
      {Key? key}) {
    return BlocBuilder<UnitCubit, UnitStates>(
      builder: (context, state) {
        return state.maybeWhen(
          loading: () {
            return ListView.builder(
              key: key,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 15,
              itemBuilder: (context, index) {
                return UnitContainer(
                  unitDetails: UnitDetailsEntity(
                    id: 0,
                    name: "",
                    productTypeId: 1,
                    ownershipTypeId: 1,
                    price: "0.0000",
                    area: 200,
                    regionId: 1,
                    location: const LocationEntity(
                      lat: "0",
                      long: "0",
                    ),
                    phone: "",
                    status: 1,
                    ownerId: 1,
                    categoryId: 1,
                    description: "",
                    reviewsAvgRating: "0",
                    isFavorite: false,
                    images: [
                      ImageEntity(path: AppImages.images.placeholder.path),
                      ImageEntity(path: AppImages.images.placeholder.path),
                      ImageEntity(path: AppImages.images.placeholder.path),
                    ],
                    owner: const OwnerEntity(
                      id: 1,
                      firstName: "",
                      lastName: "",
                      phone: "",
                    ),
                    reviews: const [],
                    category: const CategoryEntity(
                      id: 1,
                      nameAr: "",
                      nameEn: "",
                    ),
                  ),
                );
              },
            );
          },
          success: (units, currentPage, hasReachedMax) {
            return ValueListenableBuilder(
              valueListenable: selectedType,
              builder: (context, typeValue, _) {
                return ValueListenableBuilder(
                  valueListenable: selectedRegionId,
                  builder: (context, regionValue, _) {
                    // Filter units based on selectedType
                    if (units.data!.unitDetails!.isEmpty) {
                      isEnd = true;
                    }
                    if (nextPage == 1) {
                      filteredUnits = units.data!.unitDetails!;
                    } else {
                      filteredUnits.addAll(units.data!.unitDetails!);
                    }
                    isLoading = false;

                    return filteredUnits.isNotEmpty
                        ? ListView.builder(
                            key: key,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: filteredUnits.length,
                            itemBuilder: (context, index) {
                              return filteredUnits[index].owner == null
                                  ? const SizedBox.shrink()
                                  : UnitContainer(
                                      unitDetails: filteredUnits[index],
                                    );
                            },
                          )
                        : Padding(
                            padding: const EdgeInsetsDirectional.symmetric(
                                vertical: Dimensions.p10),
                            child: Center(
                              key: key,
                              child: Text(
                                S.of(context).noUnitsFound,
                                style: CustomTextStyle.kTextStyleF20,
                              ),
                            ),
                          );
                  },
                );
              },
            );
          },
          paginationError: (a) {
            return ValueListenableBuilder(
              valueListenable: selectedType,
              builder: (context, typeValue, _) {
                return ValueListenableBuilder(
                  valueListenable: selectedRegionId,
                  builder: (context, regionValue, _) {
                    // Filter units based on selectedType
                    return filteredUnits.isNotEmpty
                        ? ListView.builder(
                            key: key,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: filteredUnits.length,
                            itemBuilder: (context, index) {
                              return filteredUnits[index].owner == null
                                  ? const SizedBox.shrink()
                                  : UnitContainer(
                                      unitDetails: filteredUnits[index],
                                    );
                            },
                          )
                        : Padding(
                            padding: const EdgeInsetsDirectional.symmetric(
                                vertical: Dimensions.p10),
                            child: Center(
                              key: key,
                              child: Text(
                                S.of(context).noUnitsFound,
                                style: CustomTextStyle.kTextStyleF20,
                              ),
                            ),
                          );
                  },
                );
              },
            );
          },
          paginationLoading: () {
            return ValueListenableBuilder(
              valueListenable: selectedType,
              builder: (context, typeValue, _) {
                return ValueListenableBuilder(
                  valueListenable: selectedRegionId,
                  builder: (context, regionValue, _) {
                    // Filter units based on selectedType
                    return filteredUnits.isNotEmpty
                        ? ListView.builder(
                            key: key,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: filteredUnits.length,
                            itemBuilder: (context, index) {
                              return filteredUnits[index].owner == null
                                  ? const SizedBox.shrink()
                                  : UnitContainer(
                                      unitDetails: filteredUnits[index],
                                    );
                            },
                          )
                        : Padding(
                            padding: const EdgeInsetsDirectional.symmetric(
                                vertical: Dimensions.p10),
                            child: Center(
                              key: key,
                              child: Text(
                                S.of(context).noUnitsFound,
                                style: CustomTextStyle.kTextStyleF20,
                              ),
                            ),
                          );
                  },
                );
              },
            );
          },
          error: (failure) => StateErrorWidget(failure: failure),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
