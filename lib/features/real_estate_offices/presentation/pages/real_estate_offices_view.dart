import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/real_estate_offices_entity.dart';
import '../manager/real_estate_cubit.dart';
import '../widgets/real_estate_office_item.dart';

class RealEstateOfficesView extends StatelessWidget {
  const RealEstateOfficesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Stack(
        alignment: Alignment.topCenter,
        children: [
          BlocBuilder<RealEstateCubit, RealEstateStates>(
            builder: (context, state) {
              final officesCubit = RealEstateCubit.get(context);
              return state.maybeWhen(
                loading: () {
                  /*return GridView.builder(
                    gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      mainAxisExtent: context.queryHeight * 0.35,
                    ),
                    itemCount: 15 ,
                    itemBuilder: (context, index) {
                      return Skeletonizer(
                        child: RealEstateOfficeItem(
                          officeDetails: OfficeDetailsEntity(
                            id: 0,
                            name: "Office",
                            phone:  "+1234567890",
                            whatsapp: "+1234567890",
                            email: "info@example.com",
                            establishDate: DateTime.parse("2022-01-01"),
                            address: "Address",
                            logo: "logo",
                            description: "Description",
                            reviewsAvgRating: "0.0000",
                            reviews:  const [],
                          ),
                        ),
                      );
                    },
                  );*/
                  return const StateLoadingWidget();
                },
                success: (realEstateEntity, currentPage, hasReachedMax) {
                  final offices = realEstateEntity.data?.officesList ?? [];
                  return Column(
                    children: [
                      hGap120,
                      Expanded(
                        child: GridView.builder(
                          gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            mainAxisExtent: context.queryHeight * 0.35,
                          ),
                          itemCount: offices.length + (hasReachedMax ? 0 : 1),
                          itemBuilder: (context, index) {
                            if (index < offices.length) {
                              final office = offices[index];
                              return RealEstateOfficeItem(
                                officeDetails: office,
                              );
                            } else {
                              officesCubit.loadMoreCategories();
                              return GridView.builder(
                                gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                  mainAxisExtent: context.queryHeight * 0.35,
                                ),
                                itemCount: 15 ,
                                itemBuilder: (context, index) {
                                  return const Skeletonizer(
                                    child: RealEstateOfficeItem(
                                      officeDetails: RealEstateOfficeDetailsEntity(
                                        id: 0,
                                        firstName: "Office",
                                        lastName: "Office",
                                        phone:  "+1234567890",
                                        avatar: "",
                                        officeName: "Office",
                                        status: 0,
                                        role: "office",
                                        address: "Address",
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
            title: S.of(context).realEstateOffices,
            onTap: () => context.pop(null),
          ),
        ],
      ),),);
  }
}
