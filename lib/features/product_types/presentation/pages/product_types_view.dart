import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:karballa/features/main/home/domain/entities/product_types_entity.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../manager/product_types_cubit.dart';
import '../widgets/unit_item.dart';

class ProductTypesView extends StatelessWidget {
  final ProductTypeDataEntity type;

  const ProductTypesView({required this.type, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            BlocBuilder<ProductTypesCubit, ProductTypesStates>(
              builder: (context, state) {
                final productTypesCubit = ProductTypesCubit.get(context);
                return state.maybeWhen(
                  loading: () {
                    /* return Column(children: [
                      hGap120,
                      Expanded(
                        child: ListView.builder(
                          itemCount: 15,
                          itemBuilder: (context, index) {
                            return const Skeletonizer(
                                child:
                                    UnitItem(unitDetails: UnitDetailsEntity()));
                          },
                        ),
                      ),
                    ]); */
                    return const StateLoadingWidget();
                  },
                  success: (unitEntity, currentPage, hasReachedMax) {
                    final units = unitEntity.data?.unitDetails ?? [];
                    return Padding(
                      padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                      child: Column(children: [
                        hGap120,
                        units.isNotEmpty
                            ? Expanded(
                                child: ListView.builder(
                                  itemCount:
                                      units.length + (hasReachedMax! ? 0 : 1),
                                  itemBuilder: (context, index) {
                                    if (index < units.length) {
                                      final unit = units[index];
                                      return UnitItem(unitDetails: unit);
                                    } else {
                                      productTypesCubit
                                          .loadMoreUnits(type.id ?? 1);
                                      return const StateLoadingWidget();
                                    }
                                  },
                                ),
                              )
                            : Expanded(
                                child: Center(
                                  child: Text(
                                    S.of(context).noUnitsFound,
                                    style: CustomTextStyle.kTextStyleF18,
                                  ),
                                ),
                              ),
                      ]),
                    );
                  },
                  error: (failure) => StateErrorWidget(failure: failure),
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
            CustomAppBar(
              title: isEnglish() ? type.nameEn ?? "" : type.nameAr ?? "",
              onTap: () => context.pop(null),
            ),
          ],
        ),
      ),
    );
  }
}
