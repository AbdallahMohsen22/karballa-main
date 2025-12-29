import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:karballa/features/settings/social_media/presentation/manager/social_media_cubit.dart';

import '../../core/core.dart';
import '../../gen/assets.gen.dart';
import '../../generated/l10n.dart';
import '../main/bookmarks/presentation/manager/bookmarks_cubit.dart';
import '../main/bookmarks/presentation/pages/bookmarks_view.dart';
import '../main/chat/presentation/pages/chat_view.dart';
import '../main/home/presentation/manager/categories/categories_cubit.dart';
import '../main/home/presentation/manager/construction_companies_cubit/construction_companies_cubit.dart';
import '../main/home/presentation/manager/engineering_offices_cubit/engineering_offices_cubit.dart';
import '../main/home/presentation/manager/unit/unit_cubit.dart';
import '../main/home/presentation/pages/home_view.dart';
import '../main/settings/presentation/manager/delete_account/delete_account_cubit.dart';
import '../main/settings/presentation/pages/settings_view.dart';
import '../search/presentation/manager/search_cubit.dart';

class BottomNavBarView extends StatefulWidget {
  final int index;

  const BottomNavBarView({required this.index, super.key});

  @override
  State<BottomNavBarView> createState() => _BottomNavBarViewState();
}

class _BottomNavBarViewState extends State<BottomNavBarView> {
  int selectedIndex = 0;

  @override
  void initState() {
    selectedIndex = widget.index;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final List body = [
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => di<SearchCubit>(),
          ),
          BlocProvider(
            create: (context) =>
                di<EngineeringOfficesCubit>()..getEngineeringOffices(),
          ),
          BlocProvider(
            create: (context) =>
                di<ConstructionCompaniesCubit>()..getConstructionCompanies(),
          ),
          BlocProvider(
            create: (context) => di<CategoriesCubit>()..getCategories(),
          ),
          BlocProvider(
            create: (context) => di<UnitCubit>()..getCategoryProducts(page: 1),
          ),
          BlocProvider(
            create: (context) => di<SocialMediaCubit>()..getSocialMediaLinks(),
          ),
        ],
        child: const HomeView(),
      ),
      BlocProvider(
        create: (context) => di<BookmarksCubit>()..getBookmarks(),
        child: const BookmarksView(),
      ),
      const ChatView(),
      BlocProvider(
        create: (context) => di<DeleteAccountCubit>(),
        child: const SettingsView(),
      ),
    ];

    // Function to update the current index
    void navigateTo(int index) {
      setState(() {
        selectedIndex = index;
      });
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (shouldClose, value) async {
        shouldClose = await showDialog<bool>(
              context: context,
              builder: (context) => DefaultAlertDialog(
                title: S.of(context).areYouSureYouWantToCloseTheApp,
                btn1: S.of(context).yes,
                btn2: S.of(context).no,
                onPressed1: () {
                  context.pop(true);
                  SystemNavigator.pop();
                },
                onPressed2: () => context.pop(false),
              ),
            ) ??
            false;
      },
      child: Scaffold(
        body: body.elementAt(selectedIndex),
        bottomNavigationBar: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 97.h,
              decoration: BoxDecoration(
                color: context.customColors.primaryColor,
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(Dimensions.r35),
                  topRight: Radius.circular(Dimensions.r35),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    padding: const EdgeInsetsDirectional.all(Dimensions.p4),
                    decoration: BoxDecoration(
                      color: selectedIndex == 0
                          ? context.customColors.primaryColor.shade100
                          : Colors.transparent,
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          Dimensions.r18,
                        ),
                      ),
                    ),
                    child: IconButton(
                      icon: SvgPicture.asset(
                        AppImages.svgs.home.path,
                        height: 28.r,
                        width: 28.r,
                        fit: BoxFit.cover,
                      ),
                      onPressed: () => navigateTo(0),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsetsDirectional.all(Dimensions.p4),
                    decoration: BoxDecoration(
                      color: selectedIndex == 1
                          ? context.customColors.primaryColor.shade100
                          : Colors.transparent,
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          Dimensions.r18,
                        ),
                      ),
                    ),
                    child: IconButton(
                      icon: SvgPicture.asset(
                        AppImages.svgs.bookmark.path,
                        height: 28.r,
                        width: 28.r,
                        fit: BoxFit.cover,
                      ),
                      onPressed: () => navigateTo(1),
                    ),
                  ),
                  wGap50, // Spacer for the floating center button
                  Container(
                    padding: const EdgeInsetsDirectional.all(Dimensions.p4),
                    decoration: BoxDecoration(
                      color: selectedIndex == 2
                          ? context.customColors.primaryColor.shade100
                          : Colors.transparent,
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          Dimensions.r18,
                        ),
                      ),
                    ),
                    child: IconButton(
                      icon: SvgPicture.asset(
                        AppImages.svgs.chat.path,
                        height: 28.r,
                        width: 28.r,
                        fit: BoxFit.cover,
                      ),
                      onPressed: () => IntentUtils.openBrowserURL(url: "https://wa.me/+1234567890"),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsetsDirectional.all(Dimensions.p4),
                    decoration: BoxDecoration(
                      color: selectedIndex == 3
                          ? context.customColors.primaryColor.shade100
                          : Colors.transparent,
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          Dimensions.r18,
                        ),
                      ),
                    ),
                    child: IconButton(
                      icon: SvgPicture.asset(
                        AppImages.svgs.setting.path,
                        height: 28.r,
                        width: 28.r,
                        fit: BoxFit.cover,
                      ),
                      onPressed: () => navigateTo(3),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: -25, // Adjust to float the button above the bar
              left: context.queryWidth / 2 - 35.w,
              child: FloatingActionButton(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(
                      Dimensions.r100,
                    ),
                  ),
                ),
                onPressed: () => context.pushNamed(categoriesPageRoute),
                backgroundColor: context.customColors.secondaryColor,
                elevation: 5,
                child: SvgPicture.asset(
                  AppImages.svgs.dock.path,
                  height: 32.r,
                  width: 32.r,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
