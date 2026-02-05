import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:karballa/features/residential_complexes/presentation/manager/residential_complexes_cubit.dart';
import 'package:karballa/features/residential_complexes/presentation/pages/residential_complexes_details_view.dart';
import 'package:karballa/features/residential_complexes/presentation/pages/residential_complexes_view.dart';
import 'package:universal_platform/universal_platform.dart';

import '../../features/auth/auth_view.dart';
import '../../features/auth/change_pass/presentation/manager/change_pass_cubit.dart';
import '../../features/auth/change_pass/presentation/pages/change_pass_view.dart';
import '../../features/auth/forgot_pass/presentation/manager/forgot_pass_cubit.dart';
import '../../features/auth/forgot_pass/presentation/pages/forgot_pass_view.dart';
import '../../features/auth/login/presentation/manager/login_cubit.dart';
import '../../features/auth/login/presentation/pages/login_view.dart';
import '../../features/auth/register/presentation/manager/register_cubit.dart';
import '../../features/auth/register/presentation/pages/office_register_view.dart';
import '../../features/auth/register/presentation/pages/register_view.dart';
import '../../features/auth/reset_pass/presentation/manager/reset_pass_cubit.dart';
import '../../features/auth/reset_pass/presentation/pages/reset_pass_view.dart';
import '../../features/auth/verify_account/presentation/manager/verify_account_cubit.dart';
import '../../features/auth/verify_account/presentation/pages/verify_account_view.dart';
import '../../features/bottom_nav_bar/bottom_nav_bar_view.dart';
import '../../features/category_products/presentation/pages/categories_view.dart';
import '../../features/category_products/presentation/pages/category_properties_view.dart';
import '../../features/create_ad/presentation/manager/create_ad_cubit.dart';
import '../../features/create_ad/presentation/manager/ownership_types/ownership_types_cubit.dart';
import '../../features/create_ad/presentation/pages/create_ad_view.dart';
import '../../features/create_ad/presentation/widgets/video_player_view.dart';
import '../../features/featured_ads/presentation/manager/featured_ads_cubit.dart';
import '../../features/featured_ads/presentation/pages/featured_ads_view.dart';
import '../../features/language/presentation/pages/language_view.dart';
import '../../features/legal_division_details/presentation/pages/company_legal_details_view.dart';
import '../../features/legal_division_details/presentation/pages/legal_divisions_details_view.dart';
import '../../features/legal_divisions/presentation/pages/legal_divisions_view.dart';
import '../../features/main/bookmarks/presentation/manager/bookmarks_cubit.dart';
import '../../features/main/bookmarks/presentation/pages/bookmarks_view.dart';
import '../../features/main/home/presentation/manager/categories/categories_cubit.dart';
import '../../features/main/home/presentation/manager/construction_companies_cubit/construction_companies_cubit.dart';
import '../../features/main/home/presentation/manager/engineering_offices_cubit/engineering_offices_cubit.dart';
import '../../features/main/home/presentation/manager/product_rent_types/product_rent_types_cubit.dart';
import '../../features/main/home/presentation/manager/regions/regions_cubit.dart';
import '../../features/main/home/presentation/manager/unit/unit_cubit.dart';
import '../../features/main/home/presentation/pages/all_categories_view.dart';
import '../../features/main/home/presentation/pages/all_companies_view.dart';
import '../../features/main/home/presentation/pages/all_offices_view.dart';
import '../../features/main/home/presentation/pages/home_view.dart';
import '../../features/main/settings/presentation/pages/settings_view.dart';
import '../../features/my_ads/presentation/manager/my_ads_cubit.dart';
import '../../features/my_ads/presentation/pages/my_ads_view.dart';
import '../../features/notifications/presentation/manager/notifications_cubit.dart';
import '../../features/notifications/presentation/pages/notifications_view.dart';
import '../../features/product_types/presentation/manager/product_types_cubit.dart';
import '../../features/product_types/presentation/pages/product_types_view.dart';
import '../../features/real_estate_offices/presentation/manager/real_estate_cubit.dart';
import '../../features/real_estate_offices/presentation/pages/real_estate_office_details_view.dart';
import '../../features/real_estate_offices/presentation/pages/real_estate_offices_view.dart';
import '../../features/reviews/presentation/manager/reviews_cubit.dart';
import '../../features/reviews/presentation/pages/reviews_view.dart';
import '../../features/search/presentation/manager/search_cubit.dart';
import '../../features/search/presentation/pages/search_view.dart';
import '../../features/settings/about_us/presentation/manager/about_us_cubit.dart';
import '../../features/settings/about_us/presentation/pages/about_us_view.dart';
import '../../features/settings/contact_us/presentation/manager/contact_us_cubit.dart';
import '../../features/settings/contact_us/presentation/pages/contact_us_view.dart';
import '../../features/settings/social_media/presentation/manager/social_media_cubit.dart';
import '../../features/settings/social_media/presentation/pages/social_media_links_view.dart';
import '../../features/unit_details/presentation/manager/product_details_cubit.dart';
import '../../features/unit_details/presentation/pages/unit_details_view.dart';
import '../../features/unit_details/presentation/widgets/unit_details_video_player.dart';
import '../../features/user_profile/presentation/manager/profile_cubit.dart';
import '../../features/user_profile/presentation/pages/user_profile_view.dart';
import '../../main_view.dart';
import '../core.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppRouters {
  static Route? routeGenerator(RouteSettings settings) {
    final bool isIOS = UniversalPlatform.isIOS;
    final uri = Uri.parse(settings.name!);
    String productId = "0";

    if (uri.pathSegments.length == 2 && uri.pathSegments[0] == 'product') {
      productId = uri.pathSegments[1];
    }
    if (productPageRoute + productId == settings.name) {
      navigatorKey.currentState!.context.pushNamed(unitDetailsPageRoute,
          arguments: UnitDetailsArgs(
              unitDetails: UnitDetailsEntity(id: int.parse(productId))));
      logI('Deep link received for product ID: $productId');
    }
    switch (settings.name) {
      case mainViewPageRoute:
        return _buildRoute(const MainView(), isIOS, settings);

      case bottomNavBarPageRoute:
        final args = settings.arguments as BottomNavBarArgs;
        return _buildRoute(
          BottomNavBarView(
            index: args.index,
          ),
          isIOS,
          settings,
        );

      /// Auth Routes
      case authPageRoute:
        return _buildRoute(const AuthView(), isIOS, settings);

      case loginPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<LoginCubit>(),
            child: const LoginView(),
          ),
          isIOS,
          settings,
        );

      case registerPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<RegisterCubit>(),
            child: const RegisterView(),
          ),
          isIOS,
          settings,
        );

      case officeRegisterPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<RegisterCubit>(),
            child: const OfficeRegisterView(),
          ),
          isIOS,
          settings,
        );

      case verifyAccountPageRoute:
        final args = settings.arguments as AuthArgs;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<VerifyAccountCubit>(),
            child: VerifyAccountView(
              phone: args.phone,
              otp: args.otp ?? "000000",
            ),
          ),
          isIOS,
          settings,
        );

      case forgotPassPageRoute:
        return _buildRoute(
            BlocProvider(
              create: (context) => di<ForgotPassCubit>(),
              child: const ForgotPassView(),
            ),
            isIOS,
            settings);

      case resetPassPageRoute:
        final args = settings.arguments as AuthArgs;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ResetPassCubit>(),
            child: ResetPassView(
              email: args.phone,
            ),
          ),
          isIOS,
          settings,
        );

      case changePassPageRoute:
        final args = settings.arguments as AuthArgs;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ChangePassCubit>(),
            child: ChangePassView(
              email: args.phone,
            ),
          ),
          isIOS,
          settings,
        );

      /// Main Routes
      case homePageRoute:
        return _buildRoute(
            MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) =>
                      di<ProductRentTypesCubit>()..getProductTypes(),
                ),
                BlocProvider(
                  create: (context) => di<RegionsCubit>()..getRegions(),
                ),
                BlocProvider(
                  create: (context) => di<SearchCubit>(),
                ),
                BlocProvider(
                  create: (context) =>
                      di<EngineeringOfficesCubit>()..getEngineeringOffices(),
                ),
                BlocProvider(
                  create: (context) => di<ConstructionCompaniesCubit>()
                    ..getConstructionCompanies(),
                ),
                BlocProvider(
                  create: (context) => di<CategoriesCubit>()..getCategories(),
                ),
                BlocProvider(
                  create: (context) =>
                      di<UnitCubit>()..getCategoryProducts(page: 1),
                ),
                BlocProvider(
                  create: (context) =>
                      di<SocialMediaCubit>()..getSocialMediaLinks(),
                ),
                BlocProvider(
                  create: (context) => di<FeaturedAdsCubit>()..getFeaturedAds(),
                ),
              ],
              child: const HomeView(),
            ),
            isIOS,
            settings);

      case searchPageRoute:
        final args = settings.arguments as SearchArgs;
        return _buildRoute(
          SearchView(
            searchList: args.searchList,
          ),
          isIOS,
          settings,
        );

      case allCategoriesPageRoute:
        final args = settings.arguments as AllCategoriesArgs;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<CategoriesCubit>(),
            child: AllCategoriesView(
              categoryList: args.categoryList,
            ),
          ),
          isIOS,
          settings,
        );

      case allCompaniesPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) =>
                di<ConstructionCompaniesCubit>()..getConstructionCompanies(),
            child: const AllCompaniesView(),
          ),
          isIOS,
          settings,
        );

      case allOfficesPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) =>
                di<EngineeringOfficesCubit>()..getEngineeringOffices(),
            child: const AllOfficesView(),
          ),
          isIOS,
          settings,
        );

      case unitDetailsPageRoute:
        final args = settings.arguments as UnitDetailsArgs;
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => di<UnitCubit>(),
              ),
              BlocProvider(
                create: (context) => di<BookmarksCubit>(),
              ),
              BlocProvider(
                create: (context) => di<ProductDetailsCubit>()
                  ..getProductDetails(args.unitDetails.id ?? 1),
              ),
              BlocProvider(
                create: (context) => di<MyAdsCubit>(),
              ),
            ],
            child: UnitDetailsView(
              unitDetails: args.unitDetails,
            ),
          ),
          isIOS,
          settings,
        );
      case unitDetailsVideoPlayerPageRoute:
        final args = settings.arguments as VideoPlayerArgs;
        return _buildRoute(
          UnitDetailsVideoPlayer(
            videoUrl: args.videoUrl!,
          ),
          isIOS,
          settings,
        );

      case reviewsViewPageRoute:
        final args = settings.arguments as ReviewsArgs;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ReviewsCubit>(),
            child: ReviewsView(
              reviews: args.reviews,
              reviewableId: args.reviewableId,
            ),
          ),
          isIOS,
          settings,
        );

      case productTypesPageRoute:
        final args = settings.arguments as ProductTypesArgs;
        return _buildRoute(
          BlocProvider(
            create: (context) =>
                di<ProductTypesCubit>()..getProductsByType(args.type.id ?? 1),
            child: ProductTypesView(
              type: args.type,
            ),
          ),
          isIOS,
          settings,
        );

      case bookmarksPageRoute:
        return _buildRoute(
            BlocProvider(
              create: (context) => di<BookmarksCubit>()..getBookmarks(),
              child: const BookmarksView(),
            ),
            isIOS,
            settings);

      case settingsPageRoute:
        return _buildRoute(const SettingsView(), isIOS, settings);

      /// Category Products Routes
      case categoriesPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<CategoriesCubit>()..getCategories(),
            child: const CategoriesView(),
          ),
          isIOS,
          settings,
        );

      case categoryProductPageRoute:
        final args = settings.arguments as CategoryUnitsArgs;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<UnitCubit>()
              ..getCategoryProducts(categoryId: args.categoryId, page: 1),
            child: CategoryPropertiesView(
              categoryId: args.categoryId,
              categoryName: args.categoryName,
            ),
          ),
          isIOS,
          settings,
        );

      case featuredAdsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<FeaturedAdsCubit>()..getFeaturedAds(),
            child: const FeaturedAdsView(),
          ),
          isIOS,
          settings,
        );

      /// Create Ad Routes
      case createAdPageRoute:
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => di<CreateAdCubit>()..getCurrentLocation(),
              ),
              BlocProvider(
                create: (context) => di<CategoriesCubit>()..getCategories(),
              ),
              BlocProvider(
                create: (context) =>
                    di<OwnershipTypesCubit>()..getOwnershipTypes(),
              ),
              BlocProvider(
                create: (context) =>
                    di<ProductRentTypesCubit>()..getProductTypes(),
              ),
              BlocProvider(
                create: (context) => di<RegionsCubit>()..getRegions(),
              ),
            ],
            child: const CreateAdView(),
          ),
          isIOS,
          settings,
        );

      /// Settings Routes
      case videoPlayerPageRoute:
        final args = settings.arguments as VideoPlayerArgs;
        return _buildRoute(
            VideoPlayerView(
              videoPath: args.videoUrl!,
            ),
            isIOS,
            settings);

      /// Settings Routes
      case userProfilePageRoute:
        return _buildRoute(
            BlocProvider(
              create: (context) => di<ProfileCubit>(),
              child: const UserProfileView(),
            ),
            isIOS,
            settings);

      case myAdsPageRoute:
        return _buildRoute(
            BlocProvider(
              create: (context) => di<MyAdsCubit>()..getMyAds(),
              child: const MyAdsView(),
            ),
            isIOS,
            settings);

      case languagePageRoute:
        return _buildRoute(const LanguageView(), isIOS, settings);

      case aboutUsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AboutUsCubit>()..getAboutUsData(),
            child: const AboutUsView(),
          ),
          isIOS,
          settings,
        );

      case contactUsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ContactUsCubit>()..getContactData(),
            child: const ContactUsView(),
          ),
          isIOS,
          settings,
        );

      case socialMediaLinksPageRoute:
        return _buildRoute(const SocialMediaLinksView(), isIOS, settings);

      case legalDivisionsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) =>
                di<EngineeringOfficesCubit>()..getEngineeringOffices(),
            child: const LegalDivisionsView(),
          ),
          isIOS,
          settings,
        );

      case legalDivisionsDetailsPageRoute:
        final args = settings.arguments as LegalDivisionsArgs;
        return _buildRoute(
          LegalDivisionsDetailsView(
            office: args.office!,
          ),
          isIOS,
          settings,
        );

      case companyLegalDivisionsDetailsPageRoute:
        final args = settings.arguments as LegalDivisionsArgs;
        return _buildRoute(
          CompanyLegalDetailsView(
            company: args.company!,
          ),
          isIOS,
          settings,
        );

      case realEstateOfficesPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<RealEstateCubit>()..getRealEstateOffices(),
            child: const RealEstateOfficesView(),
          ),
          isIOS,
          settings,
        );

      case realEstateOfficeDetailsPageRoute:
        final args = settings.arguments as RealEstateArgs;
        return _buildRoute(
          BlocProvider(
            create: (context) =>
                di<RealEstateCubit>()..getOfficeUnits(args.officeDetails!.id!),
            child: RealEstateOfficeDetailsView(
              officeDetails: args.officeDetails!,
            ),
          ),
          isIOS,
          settings,
        );
      case residentialComplexesPageRoute:
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => di<ResidentialComplexesCubit>()
                  ..getResidentialComplexesOffices(),
              ),
              BlocProvider(
                create: (context) => di<UnitCubit>(),
              ),
            ],
            child: const ResidentialComplexesView(),
          ),
          isIOS,
          settings,
        );

      case residentialComplexesDetailsPageRoute:
        final args = settings.arguments as ResidentialComplexesArgs;
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => di<ResidentialComplexesCubit>(),
              ),
              BlocProvider(
                create: (context) => di<UnitCubit>(),
              ),
            ],
            child: ResidentialComplexesDetailsView(
              residentialComplexesDetailsEntity: args.officeDetails!,
            ),
          ),
          isIOS,
          settings,
        );

      case notificationsPageRoute:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<NotificationsCubit>()..getNotifications(),
            child: const NotificationsView(),
          ),
          isIOS,
          settings,
        );

      default:
        return null;
    }
  }

  static Route<dynamic> _buildRoute(
      Widget widget, bool isIOS, RouteSettings settings) {
    return isIOS
        ? CupertinoPageRoute(
            builder: (BuildContext context) => widget, settings: settings)
        : MaterialPageRoute(
            builder: (BuildContext context) => widget, settings: settings);
  }
}
