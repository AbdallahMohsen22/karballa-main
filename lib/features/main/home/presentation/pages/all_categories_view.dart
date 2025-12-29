import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:karballa/core/core.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../generated/l10n.dart';
import '../../domain/entities/categories_entity.dart';
import '../manager/categories/categories_cubit.dart';

class AllCategoriesView extends StatelessWidget {
  final List<CategoryDetailsEntity> categoryList;

  const AllCategoriesView({
    required this.categoryList,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Stack(
        children: [
          BlocBuilder<CategoriesCubit, CategoriesStates>(
            builder: (context, state) {
              final categoriesCubit = CategoriesCubit.get(context);
              return state.when(
                initial: () {
                  return ListView.builder(
                    itemCount: categoryList.length,
                    itemBuilder: (context, index) {
                      if (index < categoryList.length) {
                        final category = categoryList[index];
                        return ListTile(
                          title: Text(isEnglish () ? category.nameEn ?? "" : category.nameAr ?? ""),
                          subtitle:
                          Text(  isEnglish () ? category.descriptionEn ?? "": category.descriptionAr ?? ""),
                          leading: category.image != null
                              ? ClipRRect(
                            borderRadius: BorderRadius.all(
                                Radius.circular(Dimensions.r20)),
                            child: CachedNetworkImageWrapper(
                              imageUrl:
                              "${ApiConstants.imageUrl}${category.image!}",
                              height: 50,
                              width: 50,
                              fit: BoxFit.cover,
                            ),
                          )
                              : const Icon(Icons.category),
                        );
                      } else {
                        categoriesCubit.loadMoreCategories();
                        return Skeletonizer(
                          child: ListTile(
                              title: const Text('No Name'),
                              subtitle:
                              const Text('No Description'),
                              leading:
                              ClipRRect(
                                borderRadius: BorderRadius.all(
                                    Radius.circular(Dimensions.r20)),
                                child: const CachedNetworkImageWrapper(
                                  imageUrl: "",
                                  height: 50,
                                  width: 50,
                                  fit: BoxFit.cover,
                                ),
                              )
                          ),
                        );
                      }
                    },
                  );
                },
                loading: () {
                  return ListView.builder(
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return Skeletonizer(
                        child: ListTile(
                          title: const Text('No Name'),
                          subtitle:
                          const Text('No Description'),
                          leading:
                              ClipRRect(
                            borderRadius: BorderRadius.all(
                                Radius.circular(Dimensions.r20)),
                            child: const CachedNetworkImageWrapper(
                             imageUrl: "",
                              height: 50,
                              width: 50,
                              fit: BoxFit.cover,
                            ),
                          )
                        ),
                      );
                    },
                  );
                },
                success: (categoriesEntity, currentPage, hasReachedMax) {
                  final categories = categoriesEntity.data?.categoryList ?? [];
                  return ListView.builder(
                    itemCount: categories.length + (hasReachedMax ? 0 : 1),
                    itemBuilder: (context, index) {
                      if (index < categories.length) {
                        final category = categories[index];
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
                            borderRadius: BorderRadius.all(
                                Radius.circular(Dimensions.r20)),
                            child: CachedNetworkImageWrapper(
                              imageUrl:
                              "${ApiConstants.imageUrl}${category.image!}",
                              height: 50,
                              width: 50,
                              fit: BoxFit.cover,
                            ),
                          )
                              : const Icon(Icons.category),
                        );
                      } else {
                        categoriesCubit.loadMoreCategories();
                        return ListView.builder(
                          itemCount: 10,
                          itemBuilder: (context, index) {
                            return Skeletonizer(
                              child: ListTile(
                                  title: const Text('No Name'),
                                  subtitle:
                                  const Text('No Description'),
                                  leading:
                                  ClipRRect(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(Dimensions.r20)),
                                    child: const CachedNetworkImageWrapper(
                                      imageUrl: "",
                                      height: 50,
                                      width: 50,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                              ),
                            );
                          },
                        );
                      }
                    },
                  );
                },
                error: (failure) => StateErrorWidget(failure: failure),
              );
            },
          ),
          CustomAppBar(
            title: S.of(context).categories,
            onTap: () => context.pop(null),
          ),
        ],
      ),),
    );
  }
}
