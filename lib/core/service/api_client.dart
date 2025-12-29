import 'package:dio/dio.dart';
import 'package:karballa/features/residential_complexes/data/models/residential_complexes_model.dart';
import 'package:retrofit/retrofit.dart';

import '../../features/auth/change_pass/data/models/change_pass_model.dart';
import '../../features/auth/forgot_pass/data/models/forget_pass_model.dart';
import '../../features/auth/login/data/models/fcm_model.dart';
import '../../features/auth/login/data/models/login_model.dart';
import '../../features/auth/register/data/models/check_registered_email_model.dart';
import '../../features/auth/register/data/models/register_model.dart';
import '../../features/auth/reset_pass/data/models/reset_pass_model.dart';
import '../../features/auth/verify_account/data/models/verify_account_model.dart';
import '../../features/create_ad/data/models/create_ad_model.dart';
import '../../features/create_ad/data/models/ownership_types_model.dart';
import '../../features/main/bookmarks/data/models/bookmarks_model.dart';
import '../../features/main/home/data/models/categories/categories_model.dart';
import '../../features/main/home/data/models/construction_companies/construction_companies_model.dart';
import '../../features/main/home/data/models/engineering_offices/engineering_offices_model.dart';
import '../../features/main/home/data/models/product_types/product_types_model.dart';
import '../../features/main/home/data/models/regions/regions_model.dart';
import '../../features/my_ads/data/models/delete_my_ad_model.dart';
import '../../features/my_ads/data/models/my_ads_model.dart';
import '../../features/my_ads/data/models/status_model.dart';
import '../../features/notifications/data/model/notifications_model.dart';
import '../../features/real_estate_offices/data/models/real_estate_offices_model.dart';
import '../../features/search/data/models/search_model.dart';
import '../../features/settings/contact_us/data/models/contact_us_model.dart';
import '../../features/unit_details/data/models/product_details_model.dart';
import '../../features/user_profile/data/models/profile_model.dart';
import '../../features/main/settings/data/models/delete_account_model.dart';
import '../../features/settings/about_us/data/models/about_us_model.dart';
import '../../features/settings/social_media/data/models/social_media_links_model.dart';
import '../core.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  ///@desc     Login API
  ///@route    POST /v1/auth/login
  ///@access   Public
  @POST(ApiConstants.loginUri)
  Future<LoginModel> login(@Body() LoginModel loginModel);

  ///@desc     Update device token API
  ///@route    POST /v1/auth/update-fcm-token
  ///@access   Public
  @POST(ApiConstants.updateFcmTokenUri)
  Future<FcmModel> updateFcmDeviceToken(@Header("Authorization") String? token, @Body() FcmModel fcmModel);

  /// @desc     Check registered email api
  /// @route    POST /check-email
  /// @access   Public
  @POST(ApiConstants.checkRegisteredEmailUri)
  Future<CheckRegisteredEmailModel> checkRegisteredEmail(
      @Body() CheckRegisteredEmailModel checkRegisteredEmailModel);

  /// @desc     User register api
  /// @route    POST /register
  /// @access   Public
  @POST(ApiConstants.registerUri)
  Future<RegisterModel> register(@Body() RegisterModel registerModel);

  /// @desc     Verify account API
  /// @route    POST /verify-account
  /// @access   Public
  @POST(ApiConstants.verifyAccountUri)
  Future<VerifyAccountModel> verifyAccount(
      @Body() VerifyAccountModel verifyAccountModel);

  /// @desc     Resend activation code API
  /// @route    POST /resend-code
  /// @access   Public
  @POST(ApiConstants.resendCodeUri)
  Future<VerifyAccountModel> resendCode(
      @Body() VerifyAccountModel verifyAccountModel);

  /// @desc     User forgot his password api
  /// @route    POST /forgot-pass
  /// @access   Public
  @POST(ApiConstants.forgotPassUri)
  Future<ForgetPassModel> forgotPassword(
      @Body() ForgetPassModel forgetPassModel);

  /// @desc     Verify account API
  /// @route    POST /verify-account
  /// @access   Public
  @POST(ApiConstants.verifyAccountUri)
  Future<ResetPassModel> resetPassword(@Body() ResetPassModel resetPassModel);

  /// @desc     Resend activation code API
  /// @route    POST /resend-code
  /// @access   Public
  @POST(ApiConstants.resendCodeUri)
  Future<ResetPassModel> resendResetOtp(@Body() ResetPassModel resetPassModel);

  /// @desc     Change forgotten password API
  /// @route    POST /change-pass
  /// @access   Public
  @POST(ApiConstants.changePassUri)
  Future<ChangePassModel> changePass(@Body() ChangePassModel changePassModel);

  /// @desc     Get real estate offices API
  /// @route    POST /v1/engineering-offices
  /// @access   Public
  @GET(ApiConstants.getEngineeringOfficesUri)
  Future<EngineeringOfficesModel> getEngineeringOffices(@Query("page") num page);

  /// @desc     Get real estate offices API
  /// @route    POST /v1/engineering-offices
  /// @access   Public
  @GET(ApiConstants.getRealEstateOfficesUri)
  Future<RealEstateOfficesModel> getRealEstateOffices(@Query("page") num page);

  /// @desc     Get construction companies API
  /// @route    POST /v1/building-companies
  /// @access   Public
  @GET(ApiConstants.getConstructionCompaniesUri)
  Future<ConstructionCompaniesModel> getConstructionCompanies(@Query("page") num page);

  /// @desc     Get categories API
  /// @route    POST /v1/categories
  /// @access   Public
  @GET(ApiConstants.getCategoriesUri)
  Future<CategoriesModel> getCategories(@Query("page") num page);

  /// @desc     Get category products API
  /// @route    POST /v1/products?category_id
  /// @access   Public
  @GET(ApiConstants.getCategoryProductsUri)
  Future<UnitModel> getCategoryUnits( @Header("Authorization") String? token, @Queries() UnitModel unitModel);

  /// @desc     Delete account API
  /// @route    POST /v1/profile/delete
  /// @access   Public
  @POST(ApiConstants.deleteAccountUri)
  Future<DeleteAccountModel> deleteAccount(
      @Header("Authorization") String? token,
      @Body() DeleteAccountModel deleteAccountModel);

  /// @desc     Social Media links API
  /// @route    GET /v1/pages/social-media
  /// @access   Public
  @GET(ApiConstants.socialMediaLinksUri)
  Future<SocialMediaLinksModel> getSocialMediaLinks();

  /// @desc     About us API
  /// @route    GET /v1/pages/about
  /// @access   Public
  @GET(ApiConstants.aboutUsUri)
  Future<AboutUsModel> getAboutUsData();

  /// @desc     Contact us API
  /// @route    GET /v1/pages/contact-us
  /// @access   Public
  @GET(ApiConstants.contactUsUri)
  Future<ContactUsModel> getContactData();

  /// @desc     Create ad for a new property API
  /// @route    GET /v1/products/store
  /// @access   Public
  @MultiPart()
  @POST(ApiConstants.createAdUri)
  Future<CreateAdModel> createAd(
    @Header("Authorization") String? token,
    @Body() FormData formData,
  );

  /// @desc     Add property to favorites API
  /// @route    POST /v1/products/favorites/store
  /// @access   Public
  @POST(ApiConstants.addBookmarkUri)
  Future<BookmarksModel> addBookmark(@Header("Authorization") String token, @Body() BookmarksModel bookmarkModel);

  /// @desc     Remove property from favorites API
  /// @route    GET /v1/products/favorites/destroy
  /// @access   Public
  @GET(ApiConstants.removeBookmarkUri)
  Future<BookmarksModel> removeBookmark(@Header("Authorization") String token, @Query("id") num id);

  /// @desc     Get user favorites API
  /// @route    GET /v1/products/favorites
  /// @access   Public
  @GET(ApiConstants.getBookmarksUri)
  Future<BookmarksModel> getBookmarks(@Header("Authorization") String token);

  /// @desc     Add reviews API
  /// @route    POST /v1/reviews/store
  /// @access   Public
  @POST(ApiConstants.addReviewUri)
  Future<ReviewsModel> addReview(@Header("Authorization") String token, @Body() ReviewsModel reviewsModel);

  /// @desc     Update profile API
  /// @route    POST /v1/profile/update
  /// @access   Public
  @POST(ApiConstants.updateAccountUri)
  @MultiPart()
  Future<ProfileModel> updateProfile(@Header("Authorization") String token, @Body() FormData formData,);

  /// @desc     Get user ads
  /// @route    GET /v1/products/my-products
  /// @access   Public
  @GET(ApiConstants.getMyAdsUri)
  Future<MyAdsModel> getMyAds(@Header("Authorization") String token);

  /// @desc     Change ad status API
  /// @route    POST /v1/products/change-status
  /// @access   Public
  @POST(ApiConstants.changeMyAdStatusUri)
  Future<StatusModel> changeMyAdStatus(@Header("Authorization") String token, @Body() StatusModel statusModel);

  /// @desc     Get user ads
  /// @route    GET /v1/products/destroy
  /// @access   Public
  @GET(ApiConstants.deleteMyAdUri)
  Future<DeleteMyAdModel> deleteMyAd(@Header("Authorization") String token, @Queries() DeleteMyAdModel deleteMyAdModel);

  /// @desc     Search API
  /// @route    GET /v1/search
  /// @access   Public
  @GET(ApiConstants.searchUri)
  Future<SearchModel> searchProperty(@Header("Authorization") String token, @Queries() SearchModel searchModel);

  /// @desc     Get product details API
  /// @route    GET /v1/products/{id}
  /// @access   Public
  @GET("${ApiConstants.productDetailsUri}/{id}")
  Future<ProductDetailsModel> getProductDetails(@Header("Authorization") String token, @Path("id") num id);

  /// @desc     Get featured ads
  /// @route    GET /v1/distinct-products
  /// @access   Public
  @GET(ApiConstants.getFeaturedAdsUri)
  Future<UnitModel> getFeaturedAds(@Query("page") num page);

  /// @desc     Get products filtered by type
  /// @route    GET /v1/products/get-by-type
  /// @access   Public
  @GET(ApiConstants.getProductsByTypeUri)
  Future<UnitModel> getProductsByType(@Query("page") num page, @Query("product_type_id") num type);

  /// @desc     Get products filtered by type
  /// @route    GET /v1/products/get-by-type
  /// @access   Public
  @GET(ApiConstants.getProductsByOfficeIdUri)
  Future<UnitModel> getProductsByOfficeId(@Query("page") num page, @Query("real_estate_id") num officeId);

  /// @desc     Get ownership types
  /// @route    GET /v1/ownership-types
  /// @access   Public
  @GET(ApiConstants.getOwnershipTypesUri)
  Future<OwnershipTypesModel> getOwnershipTypes();

  /// @desc     Get product types
  /// @route    GET /v1/regions
  /// @access   Public
  @GET(ApiConstants.getRegionsUri)
  Future<RegionsModel> getRegions();

  /// @desc     Get regions
  /// @route    GET /v1/product-types
  /// @access   Public
  @GET(ApiConstants.getProductTypesUri)
  Future<ProductTypesModel> getProductTypes();

  /// @desc     Get user notifications history
  /// @route    GET /v1/user-notifications
  /// @access   Public
  @GET(ApiConstants.getNotificationsHistoryUri)
  Future<NotificationsModel> getNotifications(@Header("Authorization") String token);
  /// @desc     Get user notifications history
  /// @route    GET /v1/user-notifications
  /// @access   Public
  @GET(ApiConstants.getResidentialComplexesUri)
  Future<ResidentialComplexesModel> getResidentialComplexes(@Query("page") num page,);

  /// @desc     Increase share number
  /// @route    GET /v1/products/:id/increase-share-number
  /// @access   Public
  @PATCH(ApiConstants.increaseShareNumberUri)
  Future<ProductDetailsModel> increaseShareNumber(@Path("id") num id);
}
