import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../../../main/home/domain/entities/categories_entity.dart';
import '../../../main/home/presentation/manager/categories/categories_cubit.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            BlocBuilder<CategoriesCubit, CategoriesStates>(
              builder: (context, state) {
                final categoriesCubit = CategoriesCubit.get(context);
                return state.maybeWhen(
                  loading: () {
                    return Column(
                        children: [
                          hGap120,
                          Expanded(child: ListView.builder(
                            itemCount: 15,
                            itemBuilder: (context, index) {
                              return Skeletonizer(child: categoryItem(context, const CategoryDetailsEntity(),),);
                            },
                          ),),
                        ]
                    );
                  },
                  success: (categoriesEntity, currentPage, hasReachedMax) {
                    final categories =
                        categoriesEntity.data?.categoryList ?? [];
                    return Column(
                      children: [
                        hGap120,
                        Expanded(child: ListView.builder(
                          itemCount: categories.length + (hasReachedMax ? 0 : 1),
                          itemBuilder: (context, index) {
                            if (index < categories.length) {
                              final category = categories[index];
                              return categoryItem(context, category);
                            } else {
                              categoriesCubit.loadMoreCategories();
                              return const StateLoadingWidget();
                            }
                          },
                        ),),
                      ]
                    );
                  },
                  error: (failure) => StateErrorWidget(failure: failure),
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
            CustomAppBar(
              title: S.of(context).categories,
              onTap: () => context.pop(null),
            ),
          ],
        ),
      ),
    );
  }
}

Widget categoryItem(BuildContext context, CategoryDetailsEntity category) {
  return ListTile(
    onTap: () => context.pushNamed(
      categoryProductPageRoute,
      arguments: CategoryUnitsArgs(
        categoryId: category.id ?? 1,
        categoryName:
            isEnglish() ? category.nameEn ?? "" : category.nameAr ?? "",
      ),
    ),
    title: Text(isEnglish () ? category.nameEn ?? "" : category.nameAr ?? ""),
    subtitle:
    Text(  isEnglish () ? category.descriptionEn ?? "": category.descriptionAr ?? ""),
    leading: category.image != null
        ? ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(Dimensions.r20)),
            child: CachedNetworkImageWrapper(
              imageUrl: "${ApiConstants.imageUrl}${category.image!}",
              height: 50,
              width: 50,
              fit: BoxFit.cover,
            ),
          )
        : const Icon(Icons.category),
  );
}
