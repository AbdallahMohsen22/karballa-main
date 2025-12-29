import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:karballa/features/residential_complexes/domain/entities/residential_complexes_entity.dart';
import 'package:karballa/features/residential_complexes/presentation/widgets/residential_complexes_item.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../manager/residential_complexes_cubit.dart';
class ResidentialComplexesView extends StatelessWidget {
  const ResidentialComplexesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Stack(
        alignment: Alignment.topCenter,
        children: [
          BlocBuilder<ResidentialComplexesCubit, ResidentialComplexesState>(
            builder: (context, state) {
              final officesCubit = ResidentialComplexesCubit.get(context);
              return state.maybeWhen(
                loading: () {
                  return const StateLoadingWidget();
                },
                success: (realEstateEntity, currentPage, hasReachedMax) {
                  final offices = realEstateEntity.data?.officesList ?? [];
                  return Column(
                    children: [
                      hGap120,
                      Expanded(
                        child: ListView.builder(

                          itemCount: offices.length + (hasReachedMax ? 0 : 1),
                          itemBuilder: (context, index) {
                            if (index < offices.length) {
                              final office = offices[index];
                              return ResidentialComplexesItem(
                                residentialComplexesDetailsEntity: office,
                              );
                            } else {
                              officesCubit.loadMoreCategories();
                              return ListView.builder(
                                itemCount: 15 ,
                                itemBuilder: (context, index) {
                                  return const Skeletonizer(
                                    child: ResidentialComplexesItem(
                                      residentialComplexesDetailsEntity: ResidentialComplexesDetailsEntity(
                                        id: 0,
                                        image: ""
                                      ),
                                    ),
                                  );
                                },
                              );
                            }

                          },
                        ),
                      ),
                    ],
                  );
                },
                error: (failure) => StateErrorWidget(failure: failure),
                orElse: () => const SizedBox.shrink(),
              );
            },
          ),
          CustomAppBar(
            title: S.of(context).realEstates,
            onTap: () => context.pop(null),
          ),
        ],
      ),),);
  }
}
