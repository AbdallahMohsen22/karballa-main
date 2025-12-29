import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../../../main/home/domain/entities/engineering_offices_entity.dart';
import '../../../main/home/presentation/manager/engineering_offices_cubit/engineering_offices_cubit.dart';
import '../widgets/legal_divisions_item.dart';

class LegalDivisionsView extends StatelessWidget {
  const LegalDivisionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.all(Dimensions.p16),
              child: Column(
                children: [
                  hGap120,
                  /*CustomFormField(
                    stream: const Stream.empty(),
                    onChanged: (value) {},
                    label: S.of(context).search,
                    preIcon: Icon(
                      MdiIcons.magnify,
                      color: context.customColors.secondaryColor,
                      size: 20.r,
                    ),
                  ),
                  hGap20, */
                  BlocBuilder<EngineeringOfficesCubit, EngineeringOfficesStates>(
                    builder: (context, state) {
                      return state.maybeWhen(
                        loading: () {
                          return Expanded(
                            child: GridView.builder(
                              gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                mainAxisExtent: context.queryHeight * 0.25,
                              ),
                              itemCount: 20,
                              itemBuilder: (context, index) {
                                return const Skeletonizer(
                                  child: LegalDivisionsItem(
                                    legalDivisionDetails: OfficeDetailsEntity(),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                        success: (realEstateOffices, currentPage, hasReachedMax) {
                          return Expanded(
                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                mainAxisExtent: context.queryHeight * 0.25,
                              ),
                              itemCount: realEstateOffices.data!.officeList!.length,
                              itemBuilder: (context, index) {
                                return LegalDivisionsItem(
                                  legalDivisionDetails:realEstateOffices.data!.officeList![index],
                                );
                              },
                            ),
                          );
                        },
                        error: (failure) => StateErrorWidget(failure: failure),
                        orElse: () => const SizedBox.shrink(),
                      );
                    },
                  )
                ],
              ),
            ),
            CustomAppBar(
              title: S.of(context).legalDivisions,
              onTap: () => context.pop(null),
            ),
          ],
        ),
      ),
    );
  }
}
