import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/core.dart';
import '../../../main/home/presentation/manager/unit/unit_cubit.dart';
import '../widgets/unit_item.dart';

class CategoryPropertiesView extends StatelessWidget {
  final num categoryId;
  final String categoryName;
  const CategoryPropertiesView({required this.categoryId, required this.categoryName, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Stack(
        children: [
          BlocBuilder<UnitCubit, UnitStates>(
            builder: (context, state) {
              final unitCubit = UnitCubit.get(context);
              return state.maybeWhen(
                loading: () {
                  return Column(
                      children: [
                        hGap120,
                        Expanded(
                          child: ListView.builder(
                            itemCount: 15,
                            itemBuilder: (context, index) {
                              return const Skeletonizer(child: UnitItem(unitDetails: UnitDetailsEntity()));
                            },
                          ),
                        ),
                      ]
                  );
                },
                success: (unitEntity, currentPage, hasReachedMax) {
                  final units = unitEntity.data?.unitDetails ?? [];
                  return Padding(
                    padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                    child: Column(
                      children: [
                        hGap120,
                        Expanded(
                          child: ListView.builder(
                            itemCount: units.length + (hasReachedMax! ? 0 : 1),
                            itemBuilder: (context, index) {
                              if (index < units.length) {
                                final unit = units[index];
                                return UnitItem(unitDetails: unit);
                              } else {
                                unitCubit.loadMoreUnits(categoryId: categoryId);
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
            title: categoryName,
            onTap: () => context.pop(null),
          ),
        ],
      ),),
    );
  }
}
