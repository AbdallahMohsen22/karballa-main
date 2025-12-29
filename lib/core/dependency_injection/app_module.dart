import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:karballa/features/residential_complexes/data/repositories/residential_complexes_repo_impl.dart';
import 'package:karballa/features/residential_complexes/domain/repositories/residential_complexes_repo.dart';
import 'package:karballa/features/residential_complexes/domain/use_cases/get_residential_complexes_use_case.dart';
import 'package:karballa/features/residential_complexes/presentation/manager/residential_complexes_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/change_pass/data/repositories/change_pass_repo_impl.dart';
import '../../features/auth/change_pass/domain/repositories/change_pass_repo.dart';
import '../../features/auth/change_pass/domain/use_cases/change_pass_usecase.dart';
import '../../features/auth/change_pass/presentation/manager/change_pass_cubit.dart';
import '../../features/auth/forgot_pass/data/repositories/forget_pass_repo_impl.dart';
import '../../features/auth/forgot_pass/domain/repositories/forget_pass_repo.dart';
import '../../features/auth/forgot_pass/domain/use_cases/forget_pass_usecase.dart';
import '../../features/auth/forgot_pass/presentation/manager/forgot_pass_cubit.dart';
import '../../features/auth/login/data/repositories/login_repo_impl.dart';
import '../../features/auth/login/domain/repositories/login_repo.dart';
import '../../features/auth/login/domain/use_cases/login_use_case.dart';
import '../../features/auth/login/domain/use_cases/update_fcm_device_token_use_case.dart';
import '../../features/auth/login/presentation/manager/login_cubit.dart';
import '../../features/auth/register/data/repositories/register_repo_impl.dart';
import '../../features/auth/register/domain/repositories/register_repo.dart';
import '../../features/auth/register/domain/use_cases/check_registered_email_use_case.dart';
import '../../features/auth/register/domain/use_cases/register_usecase.dart';
import '../../features/auth/register/presentation/manager/register_cubit.dart';
import '../../features/auth/reset_pass/data/repositories/reset_pass_repo_impl.dart';
import '../../features/auth/reset_pass/domain/repositories/reset_pass_repo.dart';
import '../../features/auth/reset_pass/domain/use_cases/resend_code_usecase.dart';
import '../../features/auth/reset_pass/domain/use_cases/reset_pass_usecase.dart';
import '../../features/auth/reset_pass/presentation/manager/reset_pass_cubit.dart';
import '../../features/auth/verify_account/data/repositories/verify_account_repo_impl.dart';
import '../../features/auth/verify_account/domain/repositories/verify_account_repo.dart';
import '../../features/auth/verify_account/domain/use_cases/resend_code_usecase.dart';
import '../../features/auth/verify_account/domain/use_cases/verify_account_usecase.dart';
import '../../features/auth/verify_account/presentation/manager/verify_account_cubit.dart';
import '../../features/create_ad/data/repositories/create_ad_repo_impl.dart';
import '../../features/create_ad/domain/repositories/create_ad_repo.dart';
import '../../features/create_ad/domain/use_cases/create_ad_use_case.dart';
import '../../features/create_ad/domain/use_cases/get_ownership_types_use_case.dart';
import '../../features/create_ad/presentation/manager/create_ad_cubit.dart';
import '../../features/create_ad/presentation/manager/ownership_types/ownership_types_cubit.dart';
import '../../features/featured_ads/data/repositories/featured_ads_repo_impl.dart';
import '../../features/featured_ads/domain/repositories/featured_ads_repo.dart';
import '../../features/featured_ads/domain/use_cases/get_featured_ads_use_case.dart';
import '../../features/featured_ads/presentation/manager/featured_ads_cubit.dart';
import '../../features/main/bookmarks/data/repositories/bookmarks_repo_impl.dart';
import '../../features/main/bookmarks/domain/repositories/bookmarks_repo.dart';
import '../../features/main/bookmarks/domain/use_cases/add_bookmark_use_case.dart';
import '../../features/main/bookmarks/domain/use_cases/get_bookmarks_use_case.dart';
import '../../features/main/bookmarks/domain/use_cases/remove_bookmark_use_case.dart';
import '../../features/main/bookmarks/presentation/manager/bookmarks_cubit.dart';
import '../../features/main/home/data/repositories/home_repo_impl.dart';
import '../../features/main/home/domain/repositories/home_repo.dart';
import '../../features/main/home/domain/use_cases/get_categories_use_case.dart';
import '../../features/main/home/domain/use_cases/get_category_units_use_case.dart';
import '../../features/main/home/domain/use_cases/get_construction_companies_use_case.dart';
import '../../features/main/home/domain/use_cases/get_engineering_offices_use_case.dart';
import '../../features/main/home/domain/use_cases/get_product_types_use_case.dart';
import '../../features/main/home/domain/use_cases/get_regions_use_case.dart';
import '../../features/main/home/presentation/manager/categories/categories_cubit.dart';
import '../../features/main/home/presentation/manager/construction_companies_cubit/construction_companies_cubit.dart';
import '../../features/main/home/presentation/manager/engineering_offices_cubit/engineering_offices_cubit.dart';
import '../../features/main/home/presentation/manager/product_rent_types/product_rent_types_cubit.dart';
import '../../features/main/home/presentation/manager/regions/regions_cubit.dart';
import '../../features/main/home/presentation/manager/unit/unit_cubit.dart';
import '../../features/main/settings/data/repositories/delete_account_repo_impl.dart';
import '../../features/main/settings/domain/repositories/delete_account_repo.dart';
import '../../features/main/settings/domain/use_cases/delete_account_use_case.dart';
import '../../features/main/settings/presentation/manager/delete_account/delete_account_cubit.dart';
import '../../features/my_ads/data/repositories/my_ads_repo_impl.dart';
import '../../features/my_ads/domain/repositories/my_ads_repo.dart';
import '../../features/my_ads/domain/use_cases/change_my_ad_status_use_case.dart';
import '../../features/my_ads/domain/use_cases/delete_my_ad_use_case.dart';
import '../../features/my_ads/domain/use_cases/get_my_ads_use_case.dart';
import '../../features/my_ads/presentation/manager/my_ads_cubit.dart';
import '../../features/notifications/data/repository/notifications_repo_impl.dart';
import '../../features/notifications/domain/repository/notifications_repo.dart';
import '../../features/notifications/domain/use_case/get_notifications_use_case.dart';
import '../../features/notifications/presentation/manager/notifications_cubit.dart';
import '../../features/product_types/data/models/product_types_repo_impl.dart';
import '../../features/product_types/domain/repositories/product_types_repo.dart';
import '../../features/product_types/domain/use_cases/get_products_by_type_use_case.dart';
import '../../features/product_types/presentation/manager/product_types_cubit.dart';
import '../../features/real_estate_offices/data/repositories/real_estate_offices_repo_impl.dart';
import '../../features/real_estate_offices/domain/repositories/real_estate_offices_repo.dart';
import '../../features/real_estate_offices/domain/use_cases/get_office_units_use_case.dart';
import '../../features/real_estate_offices/domain/use_cases/get_real_estate_offices_use_case.dart';
import '../../features/real_estate_offices/presentation/manager/real_estate_cubit.dart';
import '../../features/reviews/data/repositories/reviews_repo_impl.dart';
import '../../features/reviews/domain/repositories/reviews_repo.dart';
import '../../features/reviews/domain/use_cases/add_review_use_case.dart';
import '../../features/reviews/presentation/manager/reviews_cubit.dart';
import '../../features/search/data/repositories/search_repo_impl.dart';
import '../../features/search/domain/repositories/search_repo.dart';
import '../../features/search/domain/use_cases/search_property_use_case.dart';
import '../../features/search/presentation/manager/search_cubit.dart';
import '../../features/settings/about_us/data/repositories/about_us_repo_impl.dart';
import '../../features/settings/about_us/domain/repositories/about_us_repo.dart';
import '../../features/settings/about_us/domain/use_cases/get_about_us_data_use_case.dart';
import '../../features/settings/about_us/presentation/manager/about_us_cubit.dart';
import '../../features/settings/contact_us/data/repositories/contact_us_repo_impl.dart';
import '../../features/settings/contact_us/domain/repositories/contact_us_repo.dart';
import '../../features/settings/contact_us/domain/use_cases/get_contact_data_use_case.dart';
import '../../features/settings/contact_us/presentation/manager/contact_us_cubit.dart';
import '../../features/settings/social_media/data/repositories/social_media_repo_impl.dart';
import '../../features/settings/social_media/domain/repositories/social_media_repo.dart';
import '../../features/settings/social_media/domain/use_cases/get_social_media_links_use_case.dart';
import '../../features/settings/social_media/presentation/manager/social_media_cubit.dart';
import '../../features/unit_details/data/repositories/product_details_repo_impl.dart';
import '../../features/unit_details/domain/repositories/product_details_repo.dart';
import '../../features/unit_details/domain/use_cases/get_product_details_use_case.dart';
import '../../features/unit_details/domain/use_cases/increase_share_number_use_case.dart';
import '../../features/unit_details/presentation/manager/product_details_cubit.dart';
import '../../features/user_profile/data/repositories/profile_repo_impl.dart';
import '../../features/user_profile/domain/repositories/profile_repo.dart';
import '../../features/user_profile/domain/use_cases/update_profile_use_case.dart';
import '../../features/user_profile/presentation/manager/profile_cubit.dart';
import '../core.dart';
import '../shared/cubits/app_cubit.dart';

@module
abstract class AppModule {
  /// Cubits -> useCases -> Repos -> Services

  /// <!------ LOGIN MODULE ------->
  @factoryMethod
  LoginCubit getLoginCubit(LoginUseCase loginUseCase,
          UpdateFcmDeviceTokenUseCase updateFcmDeviceTokenUseCase) =>
      LoginCubit(
          loginUseCase: loginUseCase,
          updateFcmDeviceTokenUseCase: updateFcmDeviceTokenUseCase);

  @lazySingleton
  LoginUseCase getLoginUseCase(LoginRepo loginRepo) =>
      LoginUseCase(loginRepo: loginRepo);

  @lazySingleton
  UpdateFcmDeviceTokenUseCase getUpdateFcmDeviceTokenUseCase(
          LoginRepo loginRepo) =>
      UpdateFcmDeviceTokenUseCase(loginRepo: loginRepo);

  @lazySingleton
  LoginRepo getLoginRepo(ApiClient loginService) =>
      LoginRepoImpl(loginService: loginService);

  /// <!------ REGISTER MODULE ------->
  @factoryMethod
  RegisterCubit getRegisterCubit(RegisterUseCase registerUseCase,
          CheckRegisteredEmailUseCase checkRegisteredEmailUseCase) =>
      RegisterCubit(
          registerUseCase: registerUseCase,
          checkRegisteredEmailUseCase: checkRegisteredEmailUseCase);

  @lazySingleton
  RegisterUseCase getRegisterUseCase(RegisterRepo registerRepo) =>
      RegisterUseCase(registerRepo: registerRepo);

  @lazySingleton
  CheckRegisteredEmailUseCase getCheckRegisteredEmailUseCase(
          RegisterRepo registerRepo) =>
      CheckRegisteredEmailUseCase(registerRepo: registerRepo);

  @lazySingleton
  RegisterRepo getRegisterRepo(ApiClient registerService) =>
      RegisterRepoImpl(registerService: registerService);

  /// <!------ VERIFY ACCOUNT MODULE ------->
  @factoryMethod
  VerifyAccountCubit getVerifyAccountCubit(
          VerifyAccountUseCase verifyAccountUseCase,
          VerifyResendCodeUseCase verifyResendCodeUseCase) =>
      VerifyAccountCubit(
          verifyAccountUseCase: verifyAccountUseCase,
          resendCodeUseCase: verifyResendCodeUseCase);

  @lazySingleton
  VerifyAccountUseCase getVerifyAccountUseCase(
          VerifyAccountRepo verifyAccountRepo) =>
      VerifyAccountUseCase(verifyAccountRepo: verifyAccountRepo);

  @lazySingleton
  VerifyResendCodeUseCase getVerifyResendCodeUseCase(
          VerifyAccountRepo verifyAccountRepo) =>
      VerifyResendCodeUseCase(verifyAccountRepo: verifyAccountRepo);

  @lazySingleton
  VerifyAccountRepo getVerifyAccountRepo(
          ApiClient verifyAccountService, ApiClient resendCodeService) =>
      VerifyAccountRepoImpl(
          verifyAccountService: verifyAccountService,
          resendCodeService: resendCodeService);

  /// <!------ FORGOT PASS MODULE ------->
  @factoryMethod
  ForgotPassCubit getForgotPassCubit(ForgotPassUseCase forgotPassUseCase) =>
      ForgotPassCubit(forgotPassUseCase: forgotPassUseCase);

  @lazySingleton
  ForgotPassUseCase getForgotPassUseCase(ForgotPassRepo forgotPassRepo) =>
      ForgotPassUseCase(forgotPassRepo: forgotPassRepo);

  @lazySingleton
  ForgotPassRepo getForgotPassRepo(ApiClient forgotPassService) =>
      ForgotPassRepoImpl(forgotPassService: forgotPassService);

  /// <!------ RESET PASS MODULE ------->
  @factoryMethod
  ResetPassCubit getResetPassCubit(ResetPassUseCase resetPassUseCase,
          ResendCodeUseCase resendCodeUseCase) =>
      ResetPassCubit(
          resetPassUseCase: resetPassUseCase,
          resendCodeUseCase: resendCodeUseCase);

  @lazySingleton
  ResetPassUseCase getResetPassUseCase(ResetPassRepo resetPassRepo) =>
      ResetPassUseCase(resetPassRepo: resetPassRepo);

  @lazySingleton
  ResendCodeUseCase getResendCodeUseCase(ResetPassRepo resetPassRepo) =>
      ResendCodeUseCase(resetPassRepo: resetPassRepo);

  @lazySingleton
  ResetPassRepo getResetPassRepo(
          ApiClient resetPassService, ApiClient resendCodeService) =>
      ResetPassRepoImpl(
          resetPassService: resetPassService,
          resendCodeService: resendCodeService);

  /// <!------ CHANGE PASS MODULE ------->
  @factoryMethod
  ChangePassCubit getChangePassCubit(ChangePassUseCase changePassUseCase) =>
      ChangePassCubit(changePassUseCase: changePassUseCase);

  @lazySingleton
  ChangePassUseCase getChangePassUseCase(ChangePassRepo changePassRepo) =>
      ChangePassUseCase(changePassRepo: changePassRepo);

  @lazySingleton
  ChangePassRepo getChangePassRepo(ApiClient changePassService) =>
      ChangePassRepoImpl(changePassService: changePassService);

  /// <!------ HOME MODULE ------->
  @lazySingleton
  HomeRepo getHomeRepo(ApiClient homeService) =>
      HomeRepoImpl(homeService: homeService);

  /// <!------PRODUCT RENT TYPES MODULE ------->
  @factoryMethod
  ProductRentTypesCubit getProductRentTypesCubit(
          GetProductTypesUseCase getProductTypesUseCase) =>
      ProductRentTypesCubit(getProductTypesUseCase: getProductTypesUseCase);

  @lazySingleton
  GetProductTypesUseCase getProductTypesUseCase(HomeRepo homeRepo) =>
      GetProductTypesUseCase(homeRepo: homeRepo);

  /// <!------REGIONS MODULE ------->
  @factoryMethod
  RegionsCubit getRegionsCubit(
          GetRegionsUseCase getRegionsUseCase) =>
      RegionsCubit(getRegionsUseCase: getRegionsUseCase);

  @lazySingleton
  GetRegionsUseCase getRegionsUseCase(HomeRepo homeRepo) =>
      GetRegionsUseCase(homeRepo: homeRepo);

  /// <!------ ENGINEERING OFFICES MODULE ------->
  @factoryMethod
  EngineeringOfficesCubit getEngineeringOfficesCubit(
          GetEngineeringOfficesUseCase getEngineeringOfficesUseCase) =>
      EngineeringOfficesCubit(
          getEngineeringOfficesUseCase: getEngineeringOfficesUseCase);

  @lazySingleton
  GetEngineeringOfficesUseCase getEngineeringOfficesUseCase(
          HomeRepo homeRepo) =>
      GetEngineeringOfficesUseCase(homeRepo: homeRepo);

  /// <!------ CONSTRUCTION COMPANIES MODULE ------->
  @factoryMethod
  ConstructionCompaniesCubit getConstructionCompaniesCubit(
          GetConstructionCompaniesUseCase getConstructionCompaniesUseCase) =>
      ConstructionCompaniesCubit(
          getConstructionCompaniesUseCase: getConstructionCompaniesUseCase);

  @lazySingleton
  GetConstructionCompaniesUseCase getConstructionCompaniesUseCase(
          HomeRepo homeRepo) =>
      GetConstructionCompaniesUseCase(homeRepo: homeRepo);

  /// <!------ CATEGORIES MODULE ------->
  @factoryMethod
  CategoriesCubit getCategoriesCubit(
          GetCategoriesUseCase getCategoriesUseCase) =>
      CategoriesCubit(getCategoriesUseCase: getCategoriesUseCase);

  @lazySingleton
  GetCategoriesUseCase getCategoriesUseCase(HomeRepo homeRepo) =>
      GetCategoriesUseCase(homeRepo: homeRepo);

  /// <!------ PRODUCTS MODULE ------->
  @factoryMethod
  UnitCubit getUnitCubit(GetCategoryUnitsUseCase getCategoryUnitsUseCase) =>
      UnitCubit(getCategoryUnitsUseCase: getCategoryUnitsUseCase);

  @lazySingleton
  GetCategoryUnitsUseCase getCategoryUnitUseCase(HomeRepo homeRepo) =>
      GetCategoryUnitsUseCase(homeRepo: homeRepo);

  /// <!------ DELTE ACCOUNT MODULE ------->
  @factoryMethod
  DeleteAccountCubit getDeleteAccountCubit(
          DeleteAccountUseCase deleteAccountUseCase) =>
      DeleteAccountCubit(deleteAccountUseCase: deleteAccountUseCase);

  @lazySingleton
  DeleteAccountUseCase getDeleteAccountUseCase(
          DeleteAccountRepo deleteAccountRepo) =>
      DeleteAccountUseCase(deleteAccountRepo: deleteAccountRepo);

  @lazySingleton
  DeleteAccountRepo getDeleteAccountRepo(ApiClient deleteAccountService) =>
      DeleteAccountRepoImpl(deleteAccountService: deleteAccountService);

  /// <!------ SOCIAL MEDIA LINKS MODULE ------->
  @factoryMethod
  SocialMediaCubit getSocialMediaLinksCubit(
          GetSocialMediaLinksUseCase getSocialMediaLinksUseCase) =>
      SocialMediaCubit(getSocialMediaLinksUseCase: getSocialMediaLinksUseCase);

  @lazySingleton
  GetSocialMediaLinksUseCase getSocialMediaLinksUseCase(
          SocialMediaRepo socialMediaRepo) =>
      GetSocialMediaLinksUseCase(socialMediaRepo: socialMediaRepo);

  @lazySingleton
  SocialMediaRepo getSocialMediaLinksRepo(ApiClient socialMediaService) =>
      SocialMediaRepoImpl(socialMediaService: socialMediaService);

  /// <!------ ABOUT US MODULE ------->
  @factoryMethod
  AboutUsCubit getAboutUsCubit(GetAboutUsDataUseCase getAboutUsDataUseCase) =>
      AboutUsCubit(getAboutUsDataUseCase: getAboutUsDataUseCase);

  @lazySingleton
  GetAboutUsDataUseCase getAboutUsDataUseCase(AboutUsRepo aboutUsRepo) =>
      GetAboutUsDataUseCase(aboutUsRepo: aboutUsRepo);

  @lazySingleton
  AboutUsRepo getAboutUsRepo(ApiClient aboutUsService) =>
      AboutUsRepoImpl(aboutUsService: aboutUsService);

  /// <!------ ABOUT US MODULE ------->
  @factoryMethod
  ContactUsCubit getContactUsCubit(
          GetContactDataUseCase getContactDataUseCase) =>
      ContactUsCubit(getContactDataUseCase: getContactDataUseCase);

  @lazySingleton
  GetContactDataUseCase getContactDataUseCase(ContactUsRepo contactUsRepo) =>
      GetContactDataUseCase(contactUsRepo: contactUsRepo);

  @lazySingleton
  ContactUsRepo getContactUsRepo(ApiClient contactUsService) =>
      ContactUsRepoImpl(contactUsService: contactUsService);

  /// <!------ CREATE AD MODULE ------->
  @factoryMethod
  CreateAdCubit getCreateAdCubit(CreateAdUseCase createAdUseCase) =>
      CreateAdCubit(createAdUseCase: createAdUseCase);

  @factoryMethod
  OwnershipTypesCubit getOwnershipTypesCubit(
          GetOwnershipTypesUseCase getOwnershipTypesUseCase) =>
      OwnershipTypesCubit(getOwnershipTypesUseCase: getOwnershipTypesUseCase);

  @lazySingleton
  CreateAdUseCase getCreateAdDataUseCase(CreateAdRepo createAdRepo) =>
      CreateAdUseCase(createAdRepo: createAdRepo);

  @lazySingleton
  GetOwnershipTypesUseCase getGetOwnershipTypesDataUseCase(
          CreateAdRepo createAdRepo) =>
      GetOwnershipTypesUseCase(createAdRepo: createAdRepo);

  @lazySingleton
  CreateAdRepo getCreateAdRepo(ApiClient createAdService) =>
      CreateAdRepoImpl(createAdService: createAdService);

  /// <!------ BOOKMARKS MODULE ------->
  @factoryMethod
  BookmarksCubit getBookmarksCubit(
          AddBookmarkUseCase addBookmarkUseCase,
          RemoveBookmarkUseCase removeBookmarkUseCase,
          GetBookmarksUseCase getBookmarksUseCase) =>
      BookmarksCubit(
          addBookmarkUseCase: addBookmarkUseCase,
          removeBookmarkUseCase: removeBookmarkUseCase,
          getBookmarksUseCase: getBookmarksUseCase);

  @lazySingleton
  AddBookmarkUseCase getAddBookmarksUseCase(BookmarksRepo bookmarksRepo) =>
      AddBookmarkUseCase(bookmarksRepo: bookmarksRepo);

  @lazySingleton
  RemoveBookmarkUseCase getRemoveBookmarksUseCase(
          BookmarksRepo bookmarksRepo) =>
      RemoveBookmarkUseCase(bookmarksRepo: bookmarksRepo);

  @lazySingleton
  GetBookmarksUseCase getBookmarksUseCase(BookmarksRepo bookmarksRepo) =>
      GetBookmarksUseCase(bookmarksRepo: bookmarksRepo);

  @lazySingleton
  BookmarksRepo getBookmarksRepo(ApiClient bookmarksService) =>
      BookmarksRepoImpl(bookmarksService: bookmarksService);

  /// <!------ REVIEWS  MODULE ------->
  @factoryMethod
  ReviewsCubit getReviewsCubit(AddReviewUseCase addReviewUseCase) =>
      ReviewsCubit(addReviewUseCase: addReviewUseCase);

  @lazySingleton
  AddReviewUseCase getAddReviewUseCase(ReviewsRepo reviewsRepo) =>
      AddReviewUseCase(reviewsRepo: reviewsRepo);

  @lazySingleton
  ReviewsRepo getReviewsRepo(ApiClient reviewsService) =>
      ReviewsRepoImpl(reviewsService: reviewsService);

  /// <!------ PROFILE MODULE ------->
  @factoryMethod
  ProfileCubit getProfileCubit(UpdateProfileUseCase updateProfileUseCase) =>
      ProfileCubit(updateProfileUseCase: updateProfileUseCase);

  @lazySingleton
  UpdateProfileUseCase getUpdateProfileUseCase(ProfileRepo profileRepo) =>
      UpdateProfileUseCase(profileRepo: profileRepo);

  @lazySingleton
  ProfileRepo getProfileRepo(ApiClient profileService) =>
      ProfileRepoImpl(profileService: profileService);

  /// <!------ MY ADS MODULE ------->
  @factoryMethod
  MyAdsCubit getMyAdsCubit(
          GetMyAdsUseCase getMyAdsUseCase,
          ChangeMyAdStatusUseCase changeAdStatusUseCase,
          DeleteMyAdUseCase deleteMyAdUseCase) =>
      MyAdsCubit(
          getMyAdsUseCase: getMyAdsUseCase,
          changeMyAdStatusUseCase: changeAdStatusUseCase,
          deleteMyAdUseCase: deleteMyAdUseCase);

  @lazySingleton
  GetMyAdsUseCase getGetMyAdsUseCase(MyAdsRepo myAdsRepo) =>
      GetMyAdsUseCase(myAdsRepo: myAdsRepo);

  @lazySingleton
  ChangeMyAdStatusUseCase getChangeMyAdStatusUseCase(MyAdsRepo myAdsRepo) =>
      ChangeMyAdStatusUseCase(myAdsRepo: myAdsRepo);

  @lazySingleton
  DeleteMyAdUseCase getDeleteMyAdUseCase(MyAdsRepo myAdsRepo) =>
      DeleteMyAdUseCase(myAdsRepo: myAdsRepo);

  @lazySingleton
  MyAdsRepo getMyAdsRepo(ApiClient myAdsService) =>
      MyAdsRepoImpl(myAdsService: myAdsService);

  /// <!------ MY ADS MODULE ------->
  @factoryMethod
  SearchCubit getSearchCubit(SearchPropertyUseCase searchPropertyUseCase) =>
      SearchCubit(searchPropertyUseCase: searchPropertyUseCase);

  @lazySingleton
  SearchPropertyUseCase getSearchUseCase(SearchRepo searchRepo) =>
      SearchPropertyUseCase(searchRepo: searchRepo);

  @lazySingleton
  SearchRepo getSearchRepo(ApiClient searchService) =>
      SearchRepoImpl(searchService: searchService);

  /// <!------ MY ADS MODULE ------->
  @factoryMethod
  ProductDetailsCubit getProductDetailsCubit(
          GetProductDetailsUseCase getProductDetailsUseCase, IncreaseShareNumberUseCase increaseShareNumberUseCase) =>
      ProductDetailsCubit(getProductDetailsUseCase: getProductDetailsUseCase, increaseShareNumberUseCase: increaseShareNumberUseCase);

  @lazySingleton
  GetProductDetailsUseCase getGetProductDetailsUseCase(
          ProductDetailsRepo productDetailsRepo) =>
      GetProductDetailsUseCase(productDetailsRepo: productDetailsRepo);

  @lazySingleton
  IncreaseShareNumberUseCase getIncreaseShareNumberUseCase(
          ProductDetailsRepo productDetailsRepo) =>
      IncreaseShareNumberUseCase(productDetailsRepo: productDetailsRepo);

  @lazySingleton
  ProductDetailsRepo getProductDetailsRepo(ApiClient productDetailsService) =>
      ProductDetailsRepoImpl(productDetailsService: productDetailsService);

  /// <!------ FEATURED ADS MODULE ------->
  @factoryMethod
  FeaturedAdsCubit getFeaturedAdsCubit(
          GetFeaturedAdsUseCase getFeaturedAdsUseCase) =>
      FeaturedAdsCubit(getFeaturedAdsUseCase: getFeaturedAdsUseCase);

  @lazySingleton
  GetFeaturedAdsUseCase getGetFeaturedAdsUseCase(
          FeaturedAdsRepo featuredAdsRepo) =>
      GetFeaturedAdsUseCase(featuredAdsRepo: featuredAdsRepo);

  @lazySingleton
  FeaturedAdsRepo getFeaturedAdsRepo(ApiClient featuredAdsService) =>
      FeaturedAdsRepoImpl(featuredAdsService: featuredAdsService);

  /// <!------ PRODUCT TYPES MODULE ------->
  @factoryMethod
  ProductTypesCubit getProductTypesCubit(
          GetProductsByTypeUseCase getProductsByTypeUseCase) =>
      ProductTypesCubit(getProductsByTypeUseCase: getProductsByTypeUseCase);

  @lazySingleton
  GetProductsByTypeUseCase getGetProductTypesUseCase(
          ProductTypesRepo productTypesRepo) =>
      GetProductsByTypeUseCase(productTypesRepo: productTypesRepo);

  @lazySingleton
  ProductTypesRepo getProductTypesRepo(ApiClient productTypesService) =>
      ProductTypesRepoImpl(productTypesService: productTypesService);

  /// <!------ REAL ESTATE OFFICES MODULE ------->
  @factoryMethod
  RealEstateCubit getRealEstateCubit(
          GetRealEstateOfficesUseCase getRealEstateOfficesUseCase,
          GetOfficeUnitsUseCase getOfficeUnitsUseCase) =>
      RealEstateCubit(
          getRealEstateOfficesUseCase: getRealEstateOfficesUseCase,
          getOfficeUnitsUseCase: getOfficeUnitsUseCase);

  @lazySingleton
  GetRealEstateOfficesUseCase getGetRealEstateOfficesUseCase(
          RealEstateOfficesRepo realEstateOfficesRepo) =>
      GetRealEstateOfficesUseCase(realEstateOfficesRepo: realEstateOfficesRepo);

  @lazySingleton
  GetOfficeUnitsUseCase getGetOfficeUnitsUseCase(
          RealEstateOfficesRepo realEstateOfficesRepo) =>
      GetOfficeUnitsUseCase(realEstateOfficeRepo: realEstateOfficesRepo);

  @lazySingleton
  RealEstateOfficesRepo getRealEstateRepo(ApiClient realEstateService) =>
      RealEstateOfficesRepoImpl(realEstateOfficesService: realEstateService);
 /// <!------ REAL ESTATE OFFICES MODULE ------->
  @factoryMethod
  ResidentialComplexesCubit getResidentialComplexesCubit(
          GetResidentialComplexesUseCase getResidentialComplexesUseCase,) =>
      ResidentialComplexesCubit(
          getResidentialComplexesUseCase: getResidentialComplexesUseCase,
          );

  @lazySingleton
  GetResidentialComplexesUseCase getGetResidentialComplexesUseCase(
          ResidentialComplexesRepo residentialComplexesRepo) =>
      GetResidentialComplexesUseCase(residentialComplexesRepo: residentialComplexesRepo);

  @lazySingleton
  ResidentialComplexesRepo getResidentialComplexesRepo(ApiClient residentialComplexesService) =>
      ResidentialComplexesRepoImpl(residentialComplexesService: residentialComplexesService);

  /// <!------ PRODUCT TYPES MODULE ------->
  @factoryMethod
  NotificationsCubit getNotificationsCubit(
      GetNotificationsUseCase getNotificationsUseCase) =>
      NotificationsCubit(getNotificationsUseCase: getNotificationsUseCase);

  @lazySingleton
  GetNotificationsUseCase getGetNotificationsUseCase(
      NotificationsRepo notificationsRepo) =>
      GetNotificationsUseCase(notificationsRepo: notificationsRepo);

  @lazySingleton
  NotificationsRepo getNotificationsRepo(ApiClient notificationsService) =>
      NotificationsRepoImpl(notificationsService: notificationsService);

  /// <!------ APP MODULE ------->
  @factoryMethod
  AppCubit getAppCubit(LoginUseCase loginUseCase, UpdateFcmDeviceTokenUseCase updateFcmDeviceTokenUseCase) =>
      AppCubit(loginUseCase: loginUseCase,  updateFcmDeviceTokenUseCase: updateFcmDeviceTokenUseCase);

  /// <!------ API CLIENT ------->
  @preResolve
  Future<Dio> get dio async => await DioFactory.initializeDio();

  @lazySingleton
  ApiClient getApiClient(Dio dio) => ApiClient(dio);

  /// <!------ EXTERNAL ------->
  @preResolve
  Future<SharedPreferences> get prefs async =>
      await SharedPreferences.getInstance();
}
