import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../../domain/entities/my_ads_entity.dart';
import '../manager/my_ads_cubit.dart';
import '../widgets/ad_item.dart';

class MyAdsView extends StatelessWidget {
  const MyAdsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: Dimensions.p20),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Gap(120.h),
                    BlocConsumer<MyAdsCubit, MyAdsStates>(
                      listener: (context, state) {
                        final myAdsCubit = MyAdsCubit.get(context);
                        state.maybeWhen(
                          deleteSuccess: (state) {
                            if (state.success == true) {
                              myAdsCubit.getMyAds();
                            }
                          },
                          orElse: () {},
                        );
                      },
                      builder: (context, state) {
                        return state.maybeWhen(
                          loading: () {
                            return Skeletonizer(
                              child: GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                  // childAspectRatio: 3 / 4,
                                  mainAxisExtent: context.queryHeight * 0.35,
                                ),
                                itemCount: 15,
                                itemBuilder: (context, index) {
                                  return const AdItem(
                                    myAdDetails: MyAdDetailsEntity(
                                      id: 0,
                                      name: "Skeleton",
                                      productTypeId: 1,
                                      price: "0000",
                                      area: 200,
                                      regionId: 1,
                                      phone: "",
                                      location: MyAdLocationEntity(
                                        lat: "0",
                                        long: "0",
                                      ),
                                      status: 1,
                                      ownerId: 1,
                                      categoryId: 1,
                                      description: "",
                                      isFavorite: false,
                                      images: []
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          getSuccess: (myAds) {
                            return GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                // childAspectRatio: 3 / 4,
                                mainAxisExtent: context.queryHeight * 0.35,
                              ),
                              itemCount: myAds.data!.myAdsList!.length,
                              itemBuilder: (context, index) {
                                return AdItem(
                                  myAdDetails: myAds.data!.myAdsList![index],
                                );
                              },
                            );
                          },
                          error: (failure) =>
                              StateErrorWidget(failure: failure),
                          orElse: () => const SizedBox.shrink(),
                        );
                      },
                    ),
                    hGap100,
                  ],
                ),
              ),
            ),
            CustomAppBar(
              title: S.of(context).myAds,
              onTap: () => context.pop(null),
            ),
          ],
        ),
      ),
    );
  }
}
