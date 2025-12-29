import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../../domain/entities/engineering_offices_entity.dart';
import '../manager/engineering_offices_cubit/engineering_offices_cubit.dart';
import '../widgets/office_item.dart';


class AllOfficesView extends StatelessWidget {
  const AllOfficesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Stack(
        alignment: Alignment.topCenter,
        children: [
          BlocBuilder<EngineeringOfficesCubit, EngineeringOfficesStates>(
            builder: (context, state) {
              final officesCubit = EngineeringOfficesCubit.get(context);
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
                        child: OfficeItem(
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
                success: (constructionCompaniesEntity, currentPage, hasReachedMax) {
                  final offices = constructionCompaniesEntity.data?.officeList ?? [];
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
                              return OfficeItem(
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
                                  return Skeletonizer(
                                    child: OfficeItem(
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
                                        reviews: const [],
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
              title: S.of(context).engineeringOffices,
            onTap: () => context.pop(null),
          ),
        ],
      ),),);
  }
}
