import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:toastification/toastification.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';
import '../../domain/entities/bookmarks_entity.dart';
import '../manager/bookmarks_cubit.dart';
import '../widgets/bookmark_item.dart';

class BookmarksView extends StatelessWidget {
  const BookmarksView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            BlocConsumer<BookmarksCubit, BookmarksStates>(
              listener: (context, state) {
                final bookmarksCubit = BookmarksCubit.get(context);
                state.maybeWhen(
                  removeBookmarkSuccess: (state) {
                    context.defaultSnackBar(
                      title: "Remove Success",
                      description: state.message ?? "",
                      type: ToastificationType.success,
                    );
                    bookmarksCubit.getBookmarks();
                  },
                  orElse: () {},
                );
              },
              builder: (context, state) {
                return state.maybeWhen(
                  loading: () {
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          Gap(120.h),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              // childAspectRatio: 3 / 4,
                              mainAxisExtent: context.queryHeight * 0.35,
                            ),
                            itemCount: 15,
                            itemBuilder: (context, index) {
                              return Skeletonizer(
                                child: BookmarkItem(
                                  bookmarkDetails:
                                  BookmarkDetailsEntity(
                                      id: 0,
                                      productId: 0,
                                      unit: UnitDetailsEntity(
                                        id: 0,
                                        name: "Skeleton",
                                        productTypeId: 1,
                                        ownershipTypeId: 1,
                                        price: "0000",
                                        area: 200,
                                        regionId: 1,
                                        location: const LocationEntity(
                                          lat: "0",
                                          long: "0",
                                        ),
                                        phone: "",
                                        status: 1,
                                        ownerId: 1,
                                        categoryId: 1,
                                        description: "",
                                        reviewsAvgRating: "0.0000",
                                        isFavorite: false,
                                        images: [
                                          ImageEntity(
                                              path: AppImages.images.placeholder.path),
                                          ImageEntity(
                                              path: AppImages.images.placeholder.path),
                                          ImageEntity(
                                              path: AppImages.images.placeholder.path),
                                        ],
                                        owner: const OwnerEntity(
                                          id: 1,
                                          firstName: "John",
                                          lastName: "Doe",
                                          phone: "+1234567890",
                                        ),
                                        reviews: const [],
                                        category: const CategoryEntity(
                                          id: 1,
                                          nameAr: "category",
                                          nameEn: "category",
                                        ),
                                      ),
                                      userId: 0
                                  ),
                                ),
                              );
                            },
                          ),
                          Gap(100.h),
                        ],
                      ),
                    );
                  },
                  getBookmarkSuccess: (bookmarks) {
                    return Padding(
                      padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: Dimensions.p20),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Gap(120.h),
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                // childAspectRatio: 3 / 4,
                                mainAxisExtent: context.queryHeight * 0.35,
                              ),
                              itemCount: bookmarks.data!.bookmarks!.length,
                              itemBuilder: (context, index) {
                                return BookmarkItem(
                                  bookmarkDetails:
                                      bookmarks.data!.bookmarks![index],
                                );
                              },
                            ),
                            Gap(100.h),
                          ],
                        ),
                      ),
                    );
                  },
                  error: (failure) => StateErrorWidget(failure: failure),
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
            CustomAppBar(
              title: S.of(context).bookmarks,
              onTap: () => context.pop(null),
            ),
          ],
        ),
      ),
    );
  }
}
