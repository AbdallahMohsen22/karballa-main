import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../manager/featured_ads_cubit.dart';
import '../widgets/featured_ad_item.dart';

class FeaturedAdsView extends StatelessWidget {
  const FeaturedAdsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Stack(
        children: [
          BlocBuilder<FeaturedAdsCubit, FeaturedAdsStates>(
            builder: (context, state) {
              final featuredAdsCubit = FeaturedAdsCubit.get(context);
              return state.maybeWhen(
                loading: () {
                  /*return Column(
                      children: [
                        hGap120,
                        Expanded(
                          child: ListView.builder(
                            itemCount: 15,
                            itemBuilder: (context, index) {
                              return const Skeletonizer(child: FeaturedAdItem(featuredAdDetails: UnitDetailsEntity()));
                            },
                          ),
                        ),
                      ]
                  );*/
                  return const StateLoadingWidget();
                },
                success: (featuredAds, currentPage, hasReachedMax) {
                  final ads = featuredAds.data?.unitDetails ?? [];
                  return Padding(
                    padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                    child: Column(
                        children: [
                          hGap120,
                          Expanded(
                            child: ListView.builder(
                              itemCount: ads.length + (hasReachedMax! ? 0 : 1),
                              itemBuilder: (context, index) {
                                if (index < ads.length) {
                                  final ad = ads[index];
                                  return ads[index].owner == null ?const SizedBox.shrink():FeaturedAdItem(featuredAdDetails: ad);
                                } else {
                                  featuredAdsCubit.loadMoreAds();
                                  return const StateLoadingWidget();
                                }
                              },
                            ),
                          ),
                        ]
                    ),
                  );
                },
                error: (failure) => StateErrorWidget(failure: failure),
                orElse: () => const SizedBox.shrink(),
              );
            },
          ),
          CustomAppBar(
            title: S.of(context).featuredAds,
            onTap: () => context.pop(null),
          ),
        ],
      ),),
    );
  }
}
