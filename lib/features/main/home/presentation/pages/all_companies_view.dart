import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../../domain/entities/construction_companies_entity.dart';
import '../manager/construction_companies_cubit/construction_companies_cubit.dart';
import '../widgets/company_item.dart';

class AllCompaniesView extends StatelessWidget {

  const AllCompaniesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            BlocBuilder<ConstructionCompaniesCubit,
                ConstructionCompaniesStates>(
              builder: (context, state) {
                final companiesCubit = ConstructionCompaniesCubit.get(context);
                return state.maybeWhen(
                  loading: () {
                   /* return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        mainAxisExtent: context.queryHeight * 0.35,
                      ),
                      itemCount: 15,
                      itemBuilder: (context, index) {
                        return Skeletonizer(
                          child: CompanyItem(
                            companyDetails: CompanyDetailsEntity(
                              id: 0,
                              name: "Company",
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
                  success: (constructionCompaniesEntity, currentPage,
                      hasReachedMax) {
                    final companies =
                        constructionCompaniesEntity.data?.companyList ?? [];
                    return Column(
                      children: [
                        hGap120,
                        Expanded(child: GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            mainAxisExtent: context.queryHeight * 0.35,
                          ),
                          itemCount: companies.length + (hasReachedMax ? 0 : 1),
                          itemBuilder: (context, index) {
                            if (index < companies.length) {
                              final company = companies[index];
                              return CompanyItem(
                                companyDetails: company,
                              );
                            } else {
                              companiesCubit.loadMoreCategories();
                              return GridView.builder(
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                  mainAxisExtent: context.queryHeight * 0.35,
                                ),
                                itemCount: 15,
                                itemBuilder: (context, index) {
                                  return Skeletonizer(
                                    child: CompanyItem(
                                      companyDetails: CompanyDetailsEntity(
                                        id: 0,
                                        name: "Company",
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
                              );
                            }
                          },
                        ),),
                      ],
                    );
                  },
                  error: (failure) => StateErrorWidget(failure: failure),
                  orElse: () => const SizedBox.shrink()
                );
              },
            ),
            CustomAppBar(
              title: S.of(context).constructionCompanies,
              onTap: () => context.pop(null),
            ),
          ],
        ),
      ),
    );
  }
}
