// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:karballa/core/core.dart' as _i981;
import 'package:karballa/core/dependency_injection/app_module.dart' as _i903;
import 'package:karballa/core/shared/cubits/app_cubit.dart' as _i193;
import 'package:karballa/features/auth/change_pass/domain/repositories/change_pass_repo.dart'
    as _i926;
import 'package:karballa/features/auth/change_pass/domain/use_cases/change_pass_usecase.dart'
    as _i1051;
import 'package:karballa/features/auth/change_pass/presentation/manager/change_pass_cubit.dart'
    as _i500;
import 'package:karballa/features/auth/forgot_pass/domain/repositories/forget_pass_repo.dart'
    as _i754;
import 'package:karballa/features/auth/forgot_pass/domain/use_cases/forget_pass_usecase.dart'
    as _i1044;
import 'package:karballa/features/auth/forgot_pass/presentation/manager/forgot_pass_cubit.dart'
    as _i841;
import 'package:karballa/features/auth/login/domain/repositories/login_repo.dart'
    as _i14;
import 'package:karballa/features/auth/login/domain/use_cases/login_use_case.dart'
    as _i897;
import 'package:karballa/features/auth/login/domain/use_cases/update_fcm_device_token_use_case.dart'
    as _i1073;
import 'package:karballa/features/auth/login/presentation/manager/login_cubit.dart'
    as _i216;
import 'package:karballa/features/auth/register/domain/repositories/register_repo.dart'
    as _i1042;
import 'package:karballa/features/auth/register/domain/use_cases/check_registered_email_use_case.dart'
    as _i821;
import 'package:karballa/features/auth/register/domain/use_cases/register_usecase.dart'
    as _i10;
import 'package:karballa/features/auth/register/presentation/manager/register_cubit.dart'
    as _i355;
import 'package:karballa/features/auth/reset_pass/domain/repositories/reset_pass_repo.dart'
    as _i359;
import 'package:karballa/features/auth/reset_pass/domain/use_cases/resend_code_usecase.dart'
    as _i1007;
import 'package:karballa/features/auth/reset_pass/domain/use_cases/reset_pass_usecase.dart'
    as _i474;
import 'package:karballa/features/auth/reset_pass/presentation/manager/reset_pass_cubit.dart'
    as _i831;
import 'package:karballa/features/auth/verify_account/domain/repositories/verify_account_repo.dart'
    as _i50;
import 'package:karballa/features/auth/verify_account/domain/use_cases/resend_code_usecase.dart'
    as _i984;
import 'package:karballa/features/auth/verify_account/domain/use_cases/verify_account_usecase.dart'
    as _i40;
import 'package:karballa/features/auth/verify_account/presentation/manager/verify_account_cubit.dart'
    as _i592;
import 'package:karballa/features/create_ad/domain/repositories/create_ad_repo.dart'
    as _i408;
import 'package:karballa/features/create_ad/domain/use_cases/create_ad_use_case.dart'
    as _i654;
import 'package:karballa/features/create_ad/domain/use_cases/get_ownership_types_use_case.dart'
    as _i1046;
import 'package:karballa/features/create_ad/presentation/manager/create_ad_cubit.dart'
    as _i715;
import 'package:karballa/features/create_ad/presentation/manager/ownership_types/ownership_types_cubit.dart'
    as _i14;
import 'package:karballa/features/featured_ads/domain/repositories/featured_ads_repo.dart'
    as _i764;
import 'package:karballa/features/featured_ads/domain/use_cases/get_featured_ads_use_case.dart'
    as _i1008;
import 'package:karballa/features/featured_ads/presentation/manager/featured_ads_cubit.dart'
    as _i29;
import 'package:karballa/features/main/bookmarks/domain/repositories/bookmarks_repo.dart'
    as _i293;
import 'package:karballa/features/main/bookmarks/domain/use_cases/add_bookmark_use_case.dart'
    as _i718;
import 'package:karballa/features/main/bookmarks/domain/use_cases/get_bookmarks_use_case.dart'
    as _i1070;
import 'package:karballa/features/main/bookmarks/domain/use_cases/remove_bookmark_use_case.dart'
    as _i700;
import 'package:karballa/features/main/bookmarks/presentation/manager/bookmarks_cubit.dart'
    as _i244;
import 'package:karballa/features/main/home/domain/repositories/home_repo.dart'
    as _i226;
import 'package:karballa/features/main/home/domain/use_cases/get_categories_use_case.dart'
    as _i793;
import 'package:karballa/features/main/home/domain/use_cases/get_category_units_use_case.dart'
    as _i12;
import 'package:karballa/features/main/home/domain/use_cases/get_construction_companies_use_case.dart'
    as _i841;
import 'package:karballa/features/main/home/domain/use_cases/get_engineering_offices_use_case.dart'
    as _i173;
import 'package:karballa/features/main/home/domain/use_cases/get_product_types_use_case.dart'
    as _i470;
import 'package:karballa/features/main/home/domain/use_cases/get_regions_use_case.dart'
    as _i111;
import 'package:karballa/features/main/home/presentation/manager/categories/categories_cubit.dart'
    as _i200;
import 'package:karballa/features/main/home/presentation/manager/construction_companies_cubit/construction_companies_cubit.dart'
    as _i344;
import 'package:karballa/features/main/home/presentation/manager/engineering_offices_cubit/engineering_offices_cubit.dart'
    as _i719;
import 'package:karballa/features/main/home/presentation/manager/product_rent_types/product_rent_types_cubit.dart'
    as _i942;
import 'package:karballa/features/main/home/presentation/manager/regions/regions_cubit.dart'
    as _i582;
import 'package:karballa/features/main/home/presentation/manager/unit/unit_cubit.dart'
    as _i546;
import 'package:karballa/features/main/settings/domain/repositories/delete_account_repo.dart'
    as _i827;
import 'package:karballa/features/main/settings/domain/use_cases/delete_account_use_case.dart'
    as _i480;
import 'package:karballa/features/main/settings/presentation/manager/delete_account/delete_account_cubit.dart'
    as _i984;
import 'package:karballa/features/my_ads/domain/repositories/my_ads_repo.dart'
    as _i464;
import 'package:karballa/features/my_ads/domain/use_cases/change_my_ad_status_use_case.dart'
    as _i885;
import 'package:karballa/features/my_ads/domain/use_cases/delete_my_ad_use_case.dart'
    as _i888;
import 'package:karballa/features/my_ads/domain/use_cases/get_my_ads_use_case.dart'
    as _i721;
import 'package:karballa/features/my_ads/presentation/manager/my_ads_cubit.dart'
    as _i912;
import 'package:karballa/features/notifications/domain/repository/notifications_repo.dart'
    as _i220;
import 'package:karballa/features/notifications/domain/use_case/get_notifications_use_case.dart'
    as _i742;
import 'package:karballa/features/notifications/presentation/manager/notifications_cubit.dart'
    as _i479;
import 'package:karballa/features/product_types/domain/repositories/product_types_repo.dart'
    as _i783;
import 'package:karballa/features/product_types/domain/use_cases/get_products_by_type_use_case.dart'
    as _i940;
import 'package:karballa/features/product_types/presentation/manager/product_types_cubit.dart'
    as _i953;
import 'package:karballa/features/real_estate_offices/domain/repositories/real_estate_offices_repo.dart'
    as _i1004;
import 'package:karballa/features/real_estate_offices/domain/use_cases/get_office_units_use_case.dart'
    as _i516;
import 'package:karballa/features/real_estate_offices/domain/use_cases/get_real_estate_offices_use_case.dart'
    as _i735;
import 'package:karballa/features/real_estate_offices/presentation/manager/real_estate_cubit.dart'
    as _i631;
import 'package:karballa/features/residential_complexes/domain/repositories/residential_complexes_repo.dart'
    as _i247;
import 'package:karballa/features/residential_complexes/domain/use_cases/get_residential_complexes_use_case.dart'
    as _i17;
import 'package:karballa/features/residential_complexes/presentation/manager/residential_complexes_cubit.dart'
    as _i387;
import 'package:karballa/features/reviews/domain/repositories/reviews_repo.dart'
    as _i846;
import 'package:karballa/features/reviews/domain/use_cases/add_review_use_case.dart'
    as _i959;
import 'package:karballa/features/reviews/presentation/manager/reviews_cubit.dart'
    as _i847;
import 'package:karballa/features/search/domain/repositories/search_repo.dart'
    as _i459;
import 'package:karballa/features/search/domain/use_cases/search_property_use_case.dart'
    as _i851;
import 'package:karballa/features/search/presentation/manager/search_cubit.dart'
    as _i740;
import 'package:karballa/features/settings/about_us/domain/repositories/about_us_repo.dart'
    as _i162;
import 'package:karballa/features/settings/about_us/domain/use_cases/get_about_us_data_use_case.dart'
    as _i148;
import 'package:karballa/features/settings/about_us/presentation/manager/about_us_cubit.dart'
    as _i174;
import 'package:karballa/features/settings/contact_us/domain/repositories/contact_us_repo.dart'
    as _i972;
import 'package:karballa/features/settings/contact_us/domain/use_cases/get_contact_data_use_case.dart'
    as _i954;
import 'package:karballa/features/settings/contact_us/presentation/manager/contact_us_cubit.dart'
    as _i328;
import 'package:karballa/features/settings/social_media/domain/repositories/social_media_repo.dart'
    as _i48;
import 'package:karballa/features/settings/social_media/domain/use_cases/get_social_media_links_use_case.dart'
    as _i723;
import 'package:karballa/features/settings/social_media/presentation/manager/social_media_cubit.dart'
    as _i708;
import 'package:karballa/features/unit_details/domain/repositories/product_details_repo.dart'
    as _i248;
import 'package:karballa/features/unit_details/domain/use_cases/get_product_details_use_case.dart'
    as _i258;
import 'package:karballa/features/unit_details/domain/use_cases/increase_share_number_use_case.dart'
    as _i546;
import 'package:karballa/features/unit_details/presentation/manager/product_details_cubit.dart'
    as _i47;
import 'package:karballa/features/user_profile/domain/repositories/profile_repo.dart'
    as _i675;
import 'package:karballa/features/user_profile/domain/use_cases/update_profile_use_case.dart'
    as _i817;
import 'package:karballa/features/user_profile/presentation/manager/profile_cubit.dart'
    as _i768;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    await gh.factoryAsync<_i361.Dio>(
      () => appModule.dio,
      preResolve: true,
    );
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i981.ApiClient>(
        () => appModule.getApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i846.ReviewsRepo>(
        () => appModule.getReviewsRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i972.ContactUsRepo>(
        () => appModule.getContactUsRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i959.AddReviewUseCase>(
        () => appModule.getAddReviewUseCase(gh<_i846.ReviewsRepo>()));
    gh.lazySingleton<_i220.NotificationsRepo>(
        () => appModule.getNotificationsRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i1042.RegisterRepo>(
        () => appModule.getRegisterRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i1004.RealEstateOfficesRepo>(
        () => appModule.getRealEstateRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i954.GetContactDataUseCase>(
        () => appModule.getContactDataUseCase(gh<_i972.ContactUsRepo>()));
    gh.lazySingleton<_i248.ProductDetailsRepo>(
        () => appModule.getProductDetailsRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i675.ProfileRepo>(
        () => appModule.getProfileRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i359.ResetPassRepo>(() => appModule.getResetPassRepo(
          gh<_i981.ApiClient>(),
          gh<_i981.ApiClient>(),
        ));
    gh.factory<_i847.ReviewsCubit>(
        () => appModule.getReviewsCubit(gh<_i959.AddReviewUseCase>()));
    gh.lazySingleton<_i926.ChangePassRepo>(
        () => appModule.getChangePassRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i783.ProductTypesRepo>(
        () => appModule.getProductTypesRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i258.GetProductDetailsUseCase>(() =>
        appModule.getGetProductDetailsUseCase(gh<_i248.ProductDetailsRepo>()));
    gh.lazySingleton<_i546.IncreaseShareNumberUseCase>(() => appModule
        .getIncreaseShareNumberUseCase(gh<_i248.ProductDetailsRepo>()));
    gh.lazySingleton<_i474.ResetPassUseCase>(
        () => appModule.getResetPassUseCase(gh<_i359.ResetPassRepo>()));
    gh.lazySingleton<_i1007.ResendCodeUseCase>(
        () => appModule.getResendCodeUseCase(gh<_i359.ResetPassRepo>()));
    gh.lazySingleton<_i827.DeleteAccountRepo>(
        () => appModule.getDeleteAccountRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i226.HomeRepo>(
        () => appModule.getHomeRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i735.GetRealEstateOfficesUseCase>(() => appModule
        .getGetRealEstateOfficesUseCase(gh<_i1004.RealEstateOfficesRepo>()));
    gh.lazySingleton<_i516.GetOfficeUnitsUseCase>(() =>
        appModule.getGetOfficeUnitsUseCase(gh<_i1004.RealEstateOfficesRepo>()));
    gh.lazySingleton<_i754.ForgotPassRepo>(
        () => appModule.getForgotPassRepo(gh<_i981.ApiClient>()));
    gh.factory<_i47.ProductDetailsCubit>(() => appModule.getProductDetailsCubit(
          gh<_i258.GetProductDetailsUseCase>(),
          gh<_i546.IncreaseShareNumberUseCase>(),
        ));
    gh.lazySingleton<_i764.FeaturedAdsRepo>(
        () => appModule.getFeaturedAdsRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i459.SearchRepo>(
        () => appModule.getSearchRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i408.CreateAdRepo>(
        () => appModule.getCreateAdRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i851.SearchPropertyUseCase>(
        () => appModule.getSearchUseCase(gh<_i459.SearchRepo>()));
    gh.lazySingleton<_i48.SocialMediaRepo>(
        () => appModule.getSocialMediaLinksRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i14.LoginRepo>(
        () => appModule.getLoginRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i50.VerifyAccountRepo>(
        () => appModule.getVerifyAccountRepo(
              gh<_i981.ApiClient>(),
              gh<_i981.ApiClient>(),
            ));
    gh.lazySingleton<_i10.RegisterUseCase>(
        () => appModule.getRegisterUseCase(gh<_i1042.RegisterRepo>()));
    gh.lazySingleton<_i821.CheckRegisteredEmailUseCase>(() =>
        appModule.getCheckRegisteredEmailUseCase(gh<_i1042.RegisterRepo>()));
    gh.lazySingleton<_i247.ResidentialComplexesRepo>(
        () => appModule.getResidentialComplexesRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i742.GetNotificationsUseCase>(() =>
        appModule.getGetNotificationsUseCase(gh<_i220.NotificationsRepo>()));
    gh.lazySingleton<_i1051.ChangePassUseCase>(
        () => appModule.getChangePassUseCase(gh<_i926.ChangePassRepo>()));
    gh.lazySingleton<_i162.AboutUsRepo>(
        () => appModule.getAboutUsRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i293.BookmarksRepo>(
        () => appModule.getBookmarksRepo(gh<_i981.ApiClient>()));
    gh.lazySingleton<_i464.MyAdsRepo>(
        () => appModule.getMyAdsRepo(gh<_i981.ApiClient>()));
    gh.factory<_i631.RealEstateCubit>(() => appModule.getRealEstateCubit(
          gh<_i735.GetRealEstateOfficesUseCase>(),
          gh<_i516.GetOfficeUnitsUseCase>(),
        ));
    gh.factory<_i740.SearchCubit>(
        () => appModule.getSearchCubit(gh<_i851.SearchPropertyUseCase>()));
    gh.factory<_i500.ChangePassCubit>(
        () => appModule.getChangePassCubit(gh<_i1051.ChangePassUseCase>()));
    gh.factory<_i479.NotificationsCubit>(() =>
        appModule.getNotificationsCubit(gh<_i742.GetNotificationsUseCase>()));
    gh.lazySingleton<_i470.GetProductTypesUseCase>(
        () => appModule.getProductTypesUseCase(gh<_i226.HomeRepo>()));
    gh.lazySingleton<_i111.GetRegionsUseCase>(
        () => appModule.getRegionsUseCase(gh<_i226.HomeRepo>()));
    gh.lazySingleton<_i173.GetEngineeringOfficesUseCase>(
        () => appModule.getEngineeringOfficesUseCase(gh<_i226.HomeRepo>()));
    gh.lazySingleton<_i841.GetConstructionCompaniesUseCase>(
        () => appModule.getConstructionCompaniesUseCase(gh<_i226.HomeRepo>()));
    gh.lazySingleton<_i793.GetCategoriesUseCase>(
        () => appModule.getCategoriesUseCase(gh<_i226.HomeRepo>()));
    gh.lazySingleton<_i12.GetCategoryUnitsUseCase>(
        () => appModule.getCategoryUnitUseCase(gh<_i226.HomeRepo>()));
    gh.factory<_i328.ContactUsCubit>(
        () => appModule.getContactUsCubit(gh<_i954.GetContactDataUseCase>()));
    gh.lazySingleton<_i940.GetProductsByTypeUseCase>(() =>
        appModule.getGetProductTypesUseCase(gh<_i783.ProductTypesRepo>()));
    gh.factory<_i831.ResetPassCubit>(() => appModule.getResetPassCubit(
          gh<_i474.ResetPassUseCase>(),
          gh<_i1007.ResendCodeUseCase>(),
        ));
    gh.lazySingleton<_i17.GetResidentialComplexesUseCase>(() =>
        appModule.getGetResidentialComplexesUseCase(
            gh<_i247.ResidentialComplexesRepo>()));
    gh.lazySingleton<_i897.LoginUseCase>(
        () => appModule.getLoginUseCase(gh<_i14.LoginRepo>()));
    gh.lazySingleton<_i1073.UpdateFcmDeviceTokenUseCase>(
        () => appModule.getUpdateFcmDeviceTokenUseCase(gh<_i14.LoginRepo>()));
    gh.lazySingleton<_i817.UpdateProfileUseCase>(
        () => appModule.getUpdateProfileUseCase(gh<_i675.ProfileRepo>()));
    gh.lazySingleton<_i148.GetAboutUsDataUseCase>(
        () => appModule.getAboutUsDataUseCase(gh<_i162.AboutUsRepo>()));
    gh.lazySingleton<_i480.DeleteAccountUseCase>(
        () => appModule.getDeleteAccountUseCase(gh<_i827.DeleteAccountRepo>()));
    gh.lazySingleton<_i721.GetMyAdsUseCase>(
        () => appModule.getGetMyAdsUseCase(gh<_i464.MyAdsRepo>()));
    gh.lazySingleton<_i885.ChangeMyAdStatusUseCase>(
        () => appModule.getChangeMyAdStatusUseCase(gh<_i464.MyAdsRepo>()));
    gh.lazySingleton<_i888.DeleteMyAdUseCase>(
        () => appModule.getDeleteMyAdUseCase(gh<_i464.MyAdsRepo>()));
    gh.lazySingleton<_i40.VerifyAccountUseCase>(
        () => appModule.getVerifyAccountUseCase(gh<_i50.VerifyAccountRepo>()));
    gh.lazySingleton<_i984.VerifyResendCodeUseCase>(() =>
        appModule.getVerifyResendCodeUseCase(gh<_i50.VerifyAccountRepo>()));
    gh.lazySingleton<_i1008.GetFeaturedAdsUseCase>(
        () => appModule.getGetFeaturedAdsUseCase(gh<_i764.FeaturedAdsRepo>()));
    gh.lazySingleton<_i1044.ForgotPassUseCase>(
        () => appModule.getForgotPassUseCase(gh<_i754.ForgotPassRepo>()));
    gh.factory<_i174.AboutUsCubit>(
        () => appModule.getAboutUsCubit(gh<_i148.GetAboutUsDataUseCase>()));
    gh.lazySingleton<_i723.GetSocialMediaLinksUseCase>(
        () => appModule.getSocialMediaLinksUseCase(gh<_i48.SocialMediaRepo>()));
    gh.lazySingleton<_i654.CreateAdUseCase>(
        () => appModule.getCreateAdDataUseCase(gh<_i408.CreateAdRepo>()));
    gh.lazySingleton<_i1046.GetOwnershipTypesUseCase>(() =>
        appModule.getGetOwnershipTypesDataUseCase(gh<_i408.CreateAdRepo>()));
    gh.factory<_i912.MyAdsCubit>(() => appModule.getMyAdsCubit(
          gh<_i721.GetMyAdsUseCase>(),
          gh<_i885.ChangeMyAdStatusUseCase>(),
          gh<_i888.DeleteMyAdUseCase>(),
        ));
    gh.factory<_i355.RegisterCubit>(() => appModule.getRegisterCubit(
          gh<_i10.RegisterUseCase>(),
          gh<_i821.CheckRegisteredEmailUseCase>(),
        ));
    gh.factory<_i582.RegionsCubit>(
        () => appModule.getRegionsCubit(gh<_i111.GetRegionsUseCase>()));
    gh.factory<_i953.ProductTypesCubit>(() =>
        appModule.getProductTypesCubit(gh<_i940.GetProductsByTypeUseCase>()));
    gh.factory<_i14.OwnershipTypesCubit>(() => appModule
        .getOwnershipTypesCubit(gh<_i1046.GetOwnershipTypesUseCase>()));
    gh.factory<_i592.VerifyAccountCubit>(() => appModule.getVerifyAccountCubit(
          gh<_i40.VerifyAccountUseCase>(),
          gh<_i984.VerifyResendCodeUseCase>(),
        ));
    gh.factory<_i942.ProductRentTypesCubit>(() =>
        appModule.getProductRentTypesCubit(gh<_i470.GetProductTypesUseCase>()));
    gh.lazySingleton<_i718.AddBookmarkUseCase>(
        () => appModule.getAddBookmarksUseCase(gh<_i293.BookmarksRepo>()));
    gh.lazySingleton<_i700.RemoveBookmarkUseCase>(
        () => appModule.getRemoveBookmarksUseCase(gh<_i293.BookmarksRepo>()));
    gh.lazySingleton<_i1070.GetBookmarksUseCase>(
        () => appModule.getBookmarksUseCase(gh<_i293.BookmarksRepo>()));
    gh.factory<_i387.ResidentialComplexesCubit>(() =>
        appModule.getResidentialComplexesCubit(
            gh<_i17.GetResidentialComplexesUseCase>()));
    gh.factory<_i29.FeaturedAdsCubit>(() =>
        appModule.getFeaturedAdsCubit(gh<_i1008.GetFeaturedAdsUseCase>()));
    gh.factory<_i546.UnitCubit>(
        () => appModule.getUnitCubit(gh<_i12.GetCategoryUnitsUseCase>()));
    gh.factory<_i344.ConstructionCompaniesCubit>(() =>
        appModule.getConstructionCompaniesCubit(
            gh<_i841.GetConstructionCompaniesUseCase>()));
    gh.factory<_i768.ProfileCubit>(
        () => appModule.getProfileCubit(gh<_i817.UpdateProfileUseCase>()));
    gh.factory<_i244.BookmarksCubit>(() => appModule.getBookmarksCubit(
          gh<_i718.AddBookmarkUseCase>(),
          gh<_i700.RemoveBookmarkUseCase>(),
          gh<_i1070.GetBookmarksUseCase>(),
        ));
    gh.factory<_i984.DeleteAccountCubit>(() =>
        appModule.getDeleteAccountCubit(gh<_i480.DeleteAccountUseCase>()));
    gh.factory<_i715.CreateAdCubit>(
        () => appModule.getCreateAdCubit(gh<_i654.CreateAdUseCase>()));
    gh.factory<_i216.LoginCubit>(() => appModule.getLoginCubit(
          gh<_i897.LoginUseCase>(),
          gh<_i1073.UpdateFcmDeviceTokenUseCase>(),
        ));
    gh.factory<_i193.AppCubit>(() => appModule.getAppCubit(
          gh<_i897.LoginUseCase>(),
          gh<_i1073.UpdateFcmDeviceTokenUseCase>(),
        ));
    gh.factory<_i200.CategoriesCubit>(
        () => appModule.getCategoriesCubit(gh<_i793.GetCategoriesUseCase>()));
    gh.factory<_i719.EngineeringOfficesCubit>(() => appModule
        .getEngineeringOfficesCubit(gh<_i173.GetEngineeringOfficesUseCase>()));
    gh.factory<_i708.SocialMediaCubit>(() => appModule
        .getSocialMediaLinksCubit(gh<_i723.GetSocialMediaLinksUseCase>()));
    gh.factory<_i841.ForgotPassCubit>(
        () => appModule.getForgotPassCubit(gh<_i1044.ForgotPassUseCase>()));
    return this;
  }
}

class _$AppModule extends _i903.AppModule {}
