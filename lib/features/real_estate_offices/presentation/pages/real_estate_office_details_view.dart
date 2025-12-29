import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/core.dart';
import '../../domain/entities/real_estate_offices_entity.dart';
import '../manager/real_estate_cubit.dart';
import '../widgets/contact_info_row.dart';
import '../widgets/office_info.dart';
import '../widgets/office_unit_item.dart';

class RealEstateOfficeDetailsView extends StatelessWidget {
  final RealEstateOfficeDetailsEntity officeDetails;

  const RealEstateOfficeDetailsView({required this.officeDetails, super.key});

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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    hGap120,
                    Align(
                      child: OfficeInfo(
                        legalDivisionImage:
                        "${ApiConstants.imageUrl}${officeDetails.avatar ??  ""}",
                        legalDivisionName: officeDetails.officeName  ?? "",
                        legalDivisionLocation:
                        officeDetails.address ?? "",
                      ),
                    ),
                    hGap20,
                    ContactInfoRow(
                      phone: officeDetails.phone ?? "",
                      whatsapp: officeDetails.phone ?? "",
                    ),
                    hGap10,
                    BlocBuilder<RealEstateCubit, RealEstateStates>(
                      builder: (context, state) {
                        final realEstateCubit = RealEstateCubit.get(context);
                        return state.maybeWhen(
                          loading: () {
                            return Column(
                              children: [
                                SizedBox(
                                  child: ListView.builder(
                                      shrinkWrap: true, // ✅ Prevents infinite height expansion
                                      physics: const NeverScrollableScrollPhysics(),
                                    itemCount: 10,
                                    itemBuilder: (context, index) {
                                      return const Skeletonizer(child: OfficeUnitItem(unitDetails: UnitDetailsEntity()));
                                    },
                                  ),
                                ),
                              ],
                            );
                          },
                          unitSuccess: (unitEntity, currentPage, hasReachedMax) {
                            final units = unitEntity.data?.unitDetails ?? [];
                            return Padding(
                              padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                              child: Column(
                                children: [
                                  ListView.builder(
                                    shrinkWrap: true, // ✅ Prevents infinite height expansion
                                    physics: const NeverScrollableScrollPhysics(), // Optional for smooth scrolling
                                    itemCount: units.length + (hasReachedMax ? 0 : 1),
                                    itemBuilder: (context, index) {
                                      if (index < units.length) {
                                        final unit = units[index];
                                        return OfficeUnitItem(unitDetails: unit);
                                      } else {
                                        realEstateCubit.loadMoreUnits(officeDetails.id ?? 1);
                                        return const StateLoadingWidget();
                                      }
                                    },
                                  ),
                                ],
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
            ),
            CustomAppBar(
              onTap: () => context.pop(null),
            ),
          ],
        ),
      ),
    );
  }
}
