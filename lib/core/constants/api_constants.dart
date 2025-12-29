class ApiConstants {
  ApiConstants._();

  // Token
  static String token =
      "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwOi8vbG9jYWxob3N0OjgwMDAvYXBpL3YxL2F1dGgvbG9naW4iLCJpYXQiOjE3MzcxOTcyOTgsImV4cCI6MTc1MDE1NzI5OCwibmJmIjoxNzM3MTk3Mjk4LCJqdGkiOiJHVUxBT3NjakFkYTlodUlhIiwic3ViIjoiMSIsInBydiI6IjIzYmQ1Yzg5NDlmNjAwYWRiMzllNzAxYzQwMDg3MmRiN2E1OTc2ZjcifQ.B2yabkt41fgWz_rw-ypjFZcy99ASI-d_Nyb0jmVBqv8";

  // API headers
  static const String applicationJson = "application/json";
  static const apiTimeOut = 60000;

  // API endpoints
  static const apiBaseUrl = "https://karblarealestate.com/api/";
  static const imageUrl = "https://karblarealestate.com/";
  static const loginUri = "v1/auth/login";
  static const updateFcmTokenUri = "v1/auth/update-fcm-token";
  static const forgotPassUri = "v1/auth/forget-password";
  static const resetPassUri = "v1/auth/reset-password";
  static const changePassUri = "v1/auth/reset-password";
  static const checkRegisteredEmailUri = "v1/auth/check-email";
  static const registerUri = "v1/auth/register";
  static const verifyAccountUri = "v1/auth/account-verification";
  static const resendCodeUri = "v1/auth/resend-code";
  static const getEngineeringOfficesUri = "v1/engineering-offices";
  static const getRealEstateOfficesUri = "v1/real-states-offices";
  static const getConstructionCompaniesUri = "v1/building-companies";
  static const getCategoriesUri = "v1/categories";
  static const getCategoryProductsUri = "v1/products";
  static const deleteAccountUri = "v1/profile/delete";
  static const socialMediaLinksUri = "v1/pages/social-media";
  static const aboutUsUri = "v1/pages/about";
  static const contactUsUri = "v1/pages/contact-us";
  static const createAdUri = "v1/products/store";
  static const addBookmarkUri = "v1/products/favorites/store";
  static const removeBookmarkUri = "v1/products/favorites/destroy";
  static const getBookmarksUri = "v1/products/favorites";
  static const addReviewUri = "v1/reviews/store";
  static const updateAccountUri = "v1/profile/update";
  static const getMyAdsUri = "v1/products/my-products";
  static const changeMyAdStatusUri = "v1/products/change-status";
  static const deleteMyAdUri = "v1/products/destroy";
  static const searchUri = "v1/search";
  static const productDetailsUri = "v1/products";
  static const getFeaturedAdsUri = "v1/distinct-products";
  static const getProductsByTypeUri = "v1/products/get-by-type";
  static const getProductsByOfficeIdUri = "v1/products/get-by-id";
  static const getOwnershipTypesUri = "v1/ownership-types";
  static const getProductTypesUri = "v1/product-types";
  static const getRegionsUri = "v1/regions";
  static const getNotificationsHistoryUri = "v1/user-notifications";
  static const getResidentialComplexesUri = "v1/residential-complexes";
  static const increaseShareNumberUri = "v1/products/{id}/increase-share-number";
}
