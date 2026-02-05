import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:karballa/features/residential_complexes/domain/entities/residential_complexes_entity.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import 'package:karballa/features/residential_complexes/presentation/widgets/residential_complex_container.dart';
import '../manager/residential_complexes_cubit.dart';

class ResidentialComplexesView extends StatelessWidget {
  const ResidentialComplexesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ResidentialComplexesCubit, ResidentialComplexesState>(
        builder: (context, state) {
          final officesCubit = ResidentialComplexesCubit.get(context);
          return Column(
            children: [
              CustomAppBar(
                title: S.of(context).residentialComplexes,
                onTap: () {
                  context.pop(null);
                },
              ),
              state.maybeWhen(
                loading: () => const Expanded(child: StateLoadingWidget()),
                error: (failure) =>
                    Expanded(child: StateErrorWidget(failure: failure)),
                success: (residentialComplexes, currentPage, hasReachedMax) {
                  final complexes =
                      residentialComplexes.data?.officesList ?? [];
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Dimensions.p16,
                      ),
                      child: ListView.builder(
                        itemCount: complexes.length + (hasReachedMax ? 0 : 5),
                        itemBuilder: (context, index) {
                          if (index < complexes.length) {
                            return ResidentialComplexContainer(
                              residentialComplexDetails: complexes[index],
                            );
                          } else {
                            if (index == complexes.length && !hasReachedMax) {
                              officesCubit.loadMoreCategories();
                            }
                            return Skeletonizer(
                              enabled: true,
                              child: ResidentialComplexContainer(
                                residentialComplexDetails:
                                    ResidentialComplexesDetailsEntity(
                                  id: 0,
                                  image: "",
                                  location: null,
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  );
                },
                orElse: () => const SizedBox.shrink(),
              )
            ],
          );
        },
      ),
    );
  }
}
