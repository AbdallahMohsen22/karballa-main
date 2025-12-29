import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:karballa/features/search/domain/entities/search_entity.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../widgets/search_item.dart';

class SearchView extends StatelessWidget {
  final List<SearchPropertyDetailsEntity> searchList;

  const SearchView({required this.searchList, super.key});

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
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        // childAspectRatio: 3 / 4,
                        mainAxisExtent: context.queryHeight * 0.35,
                      ),
                      itemCount: searchList.length,
                      itemBuilder: (context, index) {
                        return SearchItem(
                          propertyDetails: searchList[index],
                        );
                      },
                    ),
                    hGap100,
                  ],
                ),
              ),
            ),
            CustomAppBar(
              title: S.of(context).search,
              onTap: () => context.pushReplacementNamed(homePageRoute),
            ),
          ],
        ),
      ),
    );
  }
}
