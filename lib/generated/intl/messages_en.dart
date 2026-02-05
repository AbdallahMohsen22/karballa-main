// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(errCode, err) => "Error: ${errCode}, ${err}";

  static String m1(errCode) => "Error ${errCode}";

  static String m2(location) => "${location} away from your location";

  static String m3(phoneNumber) =>
      "Enter the 4 numbers that were sent to your phone number <a>${phoneNumber}</a>";

  static String m4(userName) => "Hello\n<a>${userName}</a>";

  static String m5(price) => "${price} <a>/Month</a>";

  static String m6(ratingCount) => "${ratingCount} Rating";

  static String m7(productId) =>
      "check out this ad https://karblarealestate.com/product/${productId}";

  static String m8(count) =>
      "${Intl.plural(count, zero: 'just now', one: '1 second ago', other: '${count} seconds ago')}";

  static String m9(count) =>
      "${Intl.plural(count, one: '1 day ago', other: '${count} days ago')}";

  static String m10(count) =>
      "${Intl.plural(count, one: '1 hour ago', other: '${count} hours ago')}";

  static String m11(count) =>
      "${Intl.plural(count, one: '1 minute ago', other: '${count} minutes ago')}";

  static String m12(description, price, id) =>
      "Hello, I\'m interested in your property *${description}* listed at *${price} IQD*. Could you please provide more details? \nhttps://karblarealestate.com/product/${id}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "ErrorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
            "Invalid data, please try again"),
        "ErrorHandler_badRequestError": MessageLookupByLibrary.simpleMessage(
            "bad request. try again later"),
        "ErrorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
            "cache error, try again later"),
        "ErrorHandler_conflictError": MessageLookupByLibrary.simpleMessage(
            "conflict found, try again later"),
        "ErrorHandler_connectionError":
            MessageLookupByLibrary.simpleMessage("Connection to server failed"),
        "ErrorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
            "Connection timeout with the server"),
        "ErrorHandler_connectionToServerFailed":
            MessageLookupByLibrary.simpleMessage(
                "Connection to the server failed due to internet connection"),
        "ErrorHandler_defaultError": MessageLookupByLibrary.simpleMessage(
            "some thing went wrong, try again later"),
        "ErrorHandler_forbiddenError": MessageLookupByLibrary.simpleMessage(
            "forbidden request. try again later"),
        "ErrorHandler_internalServerError":
            MessageLookupByLibrary.simpleMessage(
                "some thing went wrong, try again later"),
        "ErrorHandler_methodNotAllowedError":
            MessageLookupByLibrary.simpleMessage(
                "Unsupported, please try Again later"),
        "ErrorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
            "This URL is no longer available"),
        "ErrorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
            "Choose an option to continue"),
        "ErrorHandler_noContent":
            MessageLookupByLibrary.simpleMessage("success with not content"),
        "ErrorHandler_noInternetError": MessageLookupByLibrary.simpleMessage(
            "Please check your internet connection"),
        "ErrorHandler_notFoundError": MessageLookupByLibrary.simpleMessage(
            "url not found, try again later"),
        "ErrorHandler_paymentRequired":
            MessageLookupByLibrary.simpleMessage("Payment Required"),
        "ErrorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
            "Permanent redirect, method and body will not change"),
        "ErrorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
            "Receive timeout in connection with the server"),
        "ErrorHandler_requestError": MessageLookupByLibrary.simpleMessage(
            "Request to the server was cancelled"),
        "ErrorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
            "Send timeout in connection with the server"),
        "ErrorHandler_serviceUnavailable":
            MessageLookupByLibrary.simpleMessage("Server is under maintenance"),
        "ErrorHandler_somethingWentWrong":
            MessageLookupByLibrary.simpleMessage("Something went wrong"),
        "ErrorHandler_success": MessageLookupByLibrary.simpleMessage("success"),
        "ErrorHandler_timeoutError":
            MessageLookupByLibrary.simpleMessage("time out, try again late"),
        "ErrorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
            "Too many requests. Please try again later."),
        "ErrorHandler_unauthorizedError": MessageLookupByLibrary.simpleMessage(
            "user unauthorized, try again later"),
        "ErrorHandler_unavailableForLegalReasons":
            MessageLookupByLibrary.simpleMessage(
                "Access to this resource is denied due to legal reasons."),
        "ErrorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
            "some thing went wrong, try again later"),
        "ErrorHandler_unknownErrorOccurred":
            MessageLookupByLibrary.simpleMessage("Unknown error occurred"),
        "ErrorHandler_unprocessableContentError":
            MessageLookupByLibrary.simpleMessage(
                "unprocessable data, check it and try again"),
        "ErrorWidgets_errorCode":
            MessageLookupByLibrary.simpleMessage("Error Code"),
        "ErrorWidgets_errorContext":
            MessageLookupByLibrary.simpleMessage("Error Context"),
        "ErrorWidgets_errorOccurred":
            MessageLookupByLibrary.simpleMessage("Error Occurred!"),
        "ErrorWidgets_errorSummary":
            MessageLookupByLibrary.simpleMessage("Error Summary"),
        "ErrorWidgets_exception":
            MessageLookupByLibrary.simpleMessage("Exception"),
        "GeneralMessages_error": m0,
        "GeneralMessages_noImageAvailable":
            MessageLookupByLibrary.simpleMessage("No image available"),
        "GeneralMessages_stateError": m1,
        "NoInternetWidget_checkInternetConnection":
            MessageLookupByLibrary.simpleMessage(
                "Something wrong with your connection, Please try again after a moment"),
        "NoInternetWidget_noInternetConnection":
            MessageLookupByLibrary.simpleMessage("No Internet Connection"),
        "aboutUs": MessageLookupByLibrary.simpleMessage("About Us"),
        "addAnAd": MessageLookupByLibrary.simpleMessage("Add an ad"),
        "addImages": MessageLookupByLibrary.simpleMessage("Add Image(s)"),
        "addMore": MessageLookupByLibrary.simpleMessage("Add more"),
        "addPhotosOfYourProperty": MessageLookupByLibrary.simpleMessage(
            "Add <a>photos</a> of your property"),
        "addVideo": MessageLookupByLibrary.simpleMessage("Add Video"),
        "addYourReview":
            MessageLookupByLibrary.simpleMessage("Add your review"),
        "address": MessageLookupByLibrary.simpleMessage("Address"),
        "airConditioning":
            MessageLookupByLibrary.simpleMessage("Air Conditioning"),
        "almostDoneContinueFillingOutTheInformation":
            MessageLookupByLibrary.simpleMessage(
                "Almost done. Continue filling out the information"),
        "alreadyHaveAnAccount": MessageLookupByLibrary.simpleMessage(
            "Already have an account? <a>login</a>"),
        "approved": MessageLookupByLibrary.simpleMessage("Approved"),
        "areYouSureYouWantToCloseTheApp": MessageLookupByLibrary.simpleMessage(
            "Are you sure you want to close the app?"),
        "areYouSureYouWantToDeleteYourAccount":
            MessageLookupByLibrary.simpleMessage(
                "Are you sure you want to delete your account?"),
        "awayFromYourLocation": m2,
        "balcony": MessageLookupByLibrary.simpleMessage("Balcony"),
        "balconyTerrace":
            MessageLookupByLibrary.simpleMessage("Balcony/Terrace"),
        "bathroom": MessageLookupByLibrary.simpleMessage("Bathroom"),
        "bbqArea": MessageLookupByLibrary.simpleMessage("BBQ Area"),
        "beTheFirstToReviewThisProperty": MessageLookupByLibrary.simpleMessage(
            "Be the first to review this property"),
        "bedroom": MessageLookupByLibrary.simpleMessage("Bedroom"),
        "bestConstructionCompanies":
            MessageLookupByLibrary.simpleMessage("Best Construction Companies"),
        "bikeStorage": MessageLookupByLibrary.simpleMessage("Bike Storage"),
        "bookmarks": MessageLookupByLibrary.simpleMessage("Bookmarks"),
        "breif": MessageLookupByLibrary.simpleMessage("Breif"),
        "cableTV": MessageLookupByLibrary.simpleMessage("Cable TV"),
        "cafeteria": MessageLookupByLibrary.simpleMessage("Cafeteria"),
        "call": MessageLookupByLibrary.simpleMessage("Call"),
        "callNow": MessageLookupByLibrary.simpleMessage("Call Now"),
        "callNowOnWhatsapp":
            MessageLookupByLibrary.simpleMessage("Call now on Whatsapp"),
        "carChargingStations": MessageLookupByLibrary.simpleMessage(
            "Car Charging Stations (EV Charging)"),
        "categories": MessageLookupByLibrary.simpleMessage("Categories"),
        "changePassRequestSuccess": MessageLookupByLibrary.simpleMessage(
            "Your password changing request was sent to the admins, they will contact you soon"),
        "changePassword":
            MessageLookupByLibrary.simpleMessage("Change Password"),
        "changeStatus": MessageLookupByLibrary.simpleMessage("Change Status"),
        "changedMyMind":
            MessageLookupByLibrary.simpleMessage("Changed my mind"),
        "checkOutThisAd":
            MessageLookupByLibrary.simpleMessage("Check out this ad"),
        "clubhouse": MessageLookupByLibrary.simpleMessage("Clubhouse"),
        "communityGarden":
            MessageLookupByLibrary.simpleMessage("Community Garden"),
        "conciergeService":
            MessageLookupByLibrary.simpleMessage("Concierge Service"),
        "conferenceRooms":
            MessageLookupByLibrary.simpleMessage("Conference Rooms"),
        "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
        "constructionCompanies":
            MessageLookupByLibrary.simpleMessage("Construction Companies"),
        "contactUs": MessageLookupByLibrary.simpleMessage("Contact us"),
        "continueAsAGuest":
            MessageLookupByLibrary.simpleMessage("Continue as a guest"),
        "continueBtn": MessageLookupByLibrary.simpleMessage("Continue"),
        "createAdFormIndividuals": MessageLookupByLibrary.simpleMessage(
            "Create Ad Form (Individuals)"),
        "deleteAccount": MessageLookupByLibrary.simpleMessage("Delete Account"),
        "deleteAd": MessageLookupByLibrary.simpleMessage("Delete Ad"),
        "didntReceiveTheVerificationCoderesendTheVerificationCode":
            MessageLookupByLibrary.simpleMessage(
                "Didn\'t receive the verification code? <a>Resend the verification code</a>"),
        "dogPark": MessageLookupByLibrary.simpleMessage("Dog Park"),
        "dontHaveAnAccount": MessageLookupByLibrary.simpleMessage(
            "Don\'t have an account? <a>Register as user</a> or <b>Register as real estate company</b> or <c>Continue as guest</c>"),
        "electricity": MessageLookupByLibrary.simpleMessage("Electricity"),
        "elevator": MessageLookupByLibrary.simpleMessage("Elevator"),
        "email": MessageLookupByLibrary.simpleMessage("Email"),
        "energyEfficientAppliances":
            MessageLookupByLibrary.simpleMessage("Energy-Efficient Appliances"),
        "engineeringOffices":
            MessageLookupByLibrary.simpleMessage("Engineering Offices"),
        "enterBasicDetails": MessageLookupByLibrary.simpleMessage(
            "Enter the area, purpose, type, and details"),
        "enterConfirmationCode":
            MessageLookupByLibrary.simpleMessage("Enter confirmation code"),
        "enterPriceCorrectly": MessageLookupByLibrary.simpleMessage(
            "Enter the price in the correct format (optional field)"),
        "enterThe4NumbersThatWereSentToYourPhone": m3,
        "enterTheCode": MessageLookupByLibrary.simpleMessage("Enter the code"),
        "enterYoutubeLinkHere":
            MessageLookupByLibrary.simpleMessage("Enter youtube link here"),
        "environmentFacilities":
            MessageLookupByLibrary.simpleMessage("Environment/Facilities"),
        "error": MessageLookupByLibrary.simpleMessage("Error"),
        "evaluations": MessageLookupByLibrary.simpleMessage("Evaluations"),
        "eventSpaces": MessageLookupByLibrary.simpleMessage("Event Spaces"),
        "facebook": MessageLookupByLibrary.simpleMessage("Facebook"),
        "featured": MessageLookupByLibrary.simpleMessage("Featured"),
        "featuredAd": MessageLookupByLibrary.simpleMessage("Featured Ad"),
        "featuredAds": MessageLookupByLibrary.simpleMessage("Featured ads"),
        "fencedYard": MessageLookupByLibrary.simpleMessage("Fenced Yard"),
        "findAHomeApartment":
            MessageLookupByLibrary.simpleMessage("Find a Home, Apartment"),
        "findTheBestOptionForYourFutureHome":
            MessageLookupByLibrary.simpleMessage(
                "Find the best option for your <a>future home</a>"),
        "findTheBestPlaceToStayAtAGoodPrice":
            MessageLookupByLibrary.simpleMessage(
                "Find the best place to stay at a <a>good price</a>"),
        "finish": MessageLookupByLibrary.simpleMessage("Finish"),
        "fireplace": MessageLookupByLibrary.simpleMessage("Fireplace"),
        "firstName": MessageLookupByLibrary.simpleMessage("First Name"),
        "forgot": MessageLookupByLibrary.simpleMessage("Forgot Password"),
        "forgotPassword":
            MessageLookupByLibrary.simpleMessage("Forgot password?"),
        "fullyFurnished":
            MessageLookupByLibrary.simpleMessage("Fully Furnished"),
        "gardenYard": MessageLookupByLibrary.simpleMessage("Garden/Yard"),
        "gasSupply": MessageLookupByLibrary.simpleMessage("Gas Supply"),
        "gatedCommunity":
            MessageLookupByLibrary.simpleMessage("Gated Community"),
        "greenBuildingCertification": MessageLookupByLibrary.simpleMessage(
            "Green Building Certification (LEED, ENERGY STAR)"),
        "gymFitnessCenter":
            MessageLookupByLibrary.simpleMessage("Gym/Fitness Center"),
        "heating": MessageLookupByLibrary.simpleMessage("Heating"),
        "hello": m4,
        "helloFillInTheDetailsOfYourProperty":
            MessageLookupByLibrary.simpleMessage(
                "Hello, Fill in the details of your <a>property</a>"),
        "highSpeedInternet":
            MessageLookupByLibrary.simpleMessage("High-Speed Internet"),
        "home": MessageLookupByLibrary.simpleMessage("Home"),
        "homeOffice": MessageLookupByLibrary.simpleMessage("Home Office"),
        "homeTheater": MessageLookupByLibrary.simpleMessage("Home Theater"),
        "includePropertyImagesOnly": MessageLookupByLibrary.simpleMessage(
            "Include property-related images only (optional field)"),
        "indoorPool": MessageLookupByLibrary.simpleMessage("Indoor Pool"),
        "instagram": MessageLookupByLibrary.simpleMessage("Instagram"),
        "internetWiFi": MessageLookupByLibrary.simpleMessage("Internet/Wi-Fi"),
        "invalidPhoneNumber":
            MessageLookupByLibrary.simpleMessage("Invalid Phone Number"),
        "invalidPrice": MessageLookupByLibrary.simpleMessage("Invalid Price"),
        "iqd": MessageLookupByLibrary.simpleMessage("IQD"),
        "karballa": MessageLookupByLibrary.simpleMessage("Karballa"),
        "kitchen": MessageLookupByLibrary.simpleMessage("Kitchen"),
        "language": MessageLookupByLibrary.simpleMessage("Language"),
        "lastName": MessageLookupByLibrary.simpleMessage("Last Name"),
        "laundryRoom": MessageLookupByLibrary.simpleMessage("Laundry Room"),
        "legalDivisions":
            MessageLookupByLibrary.simpleMessage("Legal Divisions"),
        "livingRoom": MessageLookupByLibrary.simpleMessage("Living Room"),
        "location": MessageLookupByLibrary.simpleMessage("Location"),
        "locationAndUtilities":
            MessageLookupByLibrary.simpleMessage("Location and Utilities"),
        "locationPermissionIsDenied": MessageLookupByLibrary.simpleMessage(
            "Location permission is denied."),
        "locationServiceIsDisabled": MessageLookupByLibrary.simpleMessage(
            "Location service is disabled."),
        "login": MessageLookupByLibrary.simpleMessage("Login"),
        "logout": MessageLookupByLibrary.simpleMessage("Logout"),
        "mentionAreaSize": MessageLookupByLibrary.simpleMessage(
            "Mention details such as the area/size"),
        "modernKitchen": MessageLookupByLibrary.simpleMessage("Modern Kitchen"),
        "month": MessageLookupByLibrary.simpleMessage("Month"),
        "myAds": MessageLookupByLibrary.simpleMessage("My Ads"),
        "newVersionUpdate":
            MessageLookupByLibrary.simpleMessage("New Version Update"),
        "next": MessageLookupByLibrary.simpleMessage("Next"),
        "no": MessageLookupByLibrary.simpleMessage("No"),
        "noReviews": MessageLookupByLibrary.simpleMessage("No Reviews"),
        "noUnitsFound": MessageLookupByLibrary.simpleMessage("No units found"),
        "noiseReductionFeatures":
            MessageLookupByLibrary.simpleMessage("Noise Reduction Features"),
        "normalAd": MessageLookupByLibrary.simpleMessage("Normal Ad"),
        "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
        "officeAddress":
            MessageLookupByLibrary.simpleMessage("Real Estate Company address"),
        "officeName":
            MessageLookupByLibrary.simpleMessage("Real Estate Company name"),
        "others": MessageLookupByLibrary.simpleMessage("Others"),
        "outdoorSeating":
            MessageLookupByLibrary.simpleMessage("Outdoor Seating"),
        "ownershipType": MessageLookupByLibrary.simpleMessage("Ownership Type"),
        "parking": MessageLookupByLibrary.simpleMessage(
            "Parking (Garage, Driveway, Covered Parking)"),
        "parkingLot": MessageLookupByLibrary.simpleMessage("Parking Lot"),
        "password": MessageLookupByLibrary.simpleMessage("Password"),
        "passwordConfirmation":
            MessageLookupByLibrary.simpleMessage("Password Confirmation"),
        "passwordMustBeAtLeast8Characters":
            MessageLookupByLibrary.simpleMessage(
                "Password must be at least 8 characters"),
        "passwordsDoNotMatch":
            MessageLookupByLibrary.simpleMessage("Passwords do not match"),
        "passwordsDoesNotMatch":
            MessageLookupByLibrary.simpleMessage("Passwords does not match"),
        "pending": MessageLookupByLibrary.simpleMessage("Pending"),
        "perMonth": MessageLookupByLibrary.simpleMessage("Per Month"),
        "personalAccount":
            MessageLookupByLibrary.simpleMessage("Personal Account"),
        "petFriendlyFeatures":
            MessageLookupByLibrary.simpleMessage("Pet-Friendly Features"),
        "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone Number"),
        "phoneNumberAlreadyRegistered": MessageLookupByLibrary.simpleMessage(
            "Phone number already registered"),
        "pinIsIncorrect":
            MessageLookupByLibrary.simpleMessage("Pin is incorrect"),
        "pinterest": MessageLookupByLibrary.simpleMessage("Pinterest"),
        "playground": MessageLookupByLibrary.simpleMessage("Playground"),
        "pleaseConfirmYourNewPassword": MessageLookupByLibrary.simpleMessage(
            "Please confirm your new password"),
        "pleaseConfirmYourPassword": MessageLookupByLibrary.simpleMessage(
            "Please confirm your password"),
        "pleaseEnter": MessageLookupByLibrary.simpleMessage("Please enter"),
        "pleaseEnterAValidEmail":
            MessageLookupByLibrary.simpleMessage("Please enter a valid email"),
        "pleaseEnterAValidPhoneNumber": MessageLookupByLibrary.simpleMessage(
            "Please enter a valid phone number"),
        "pleaseEnterTheActivationCode": MessageLookupByLibrary.simpleMessage(
            "Please enter the activation code"),
        "pleaseEnterValidPhoneNumber": MessageLookupByLibrary.simpleMessage(
            "Please enter a valid phone number"),
        "pleaseEnterValidPrice":
            MessageLookupByLibrary.simpleMessage("Please enter a valid price"),
        "pleaseEnterYourEmail":
            MessageLookupByLibrary.simpleMessage("Please enter your email"),
        "pleaseEnterYourFirstName": MessageLookupByLibrary.simpleMessage(
            "Please enter your first name"),
        "pleaseEnterYourLastName":
            MessageLookupByLibrary.simpleMessage("Please enter your last name"),
        "pleaseEnterYourNewPassword": MessageLookupByLibrary.simpleMessage(
            "Please enter your new password"),
        "pleaseEnterYourPassword":
            MessageLookupByLibrary.simpleMessage("Please enter your password"),
        "pleaseEnterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
            "Please enter your phone number"),
        "pleaseFillAllRequiredFields": MessageLookupByLibrary.simpleMessage(
            "Please fill the following required fields"),
        "price": MessageLookupByLibrary.simpleMessage("Price"),
        "priceMustBeAdded":
            MessageLookupByLibrary.simpleMessage("Price must be added"),
        "priceMustBeGreaterThanZero": MessageLookupByLibrary.simpleMessage(
            "Price must be greater than zero"),
        "pricePerMonth": m5,
        "privateBeachAccess":
            MessageLookupByLibrary.simpleMessage("Private Beach Access"),
        "propertyDescription":
            MessageLookupByLibrary.simpleMessage("Property Description"),
        "propertyDescriptionMustBeAdded": MessageLookupByLibrary.simpleMessage(
            "Property description must be added"),
        "propertyDetails":
            MessageLookupByLibrary.simpleMessage("Property Details"),
        "propertyImages":
            MessageLookupByLibrary.simpleMessage("Property Images"),
        "propertyImagesMustBeAdded": MessageLookupByLibrary.simpleMessage(
            "Property Images Must Be Added"),
        "propertyType": MessageLookupByLibrary.simpleMessage("Property Type"),
        "proximityToHospitals":
            MessageLookupByLibrary.simpleMessage("Proximity to Hospitals"),
        "proximityToParks":
            MessageLookupByLibrary.simpleMessage("Proximity to Parks"),
        "proximityToPublicTransport": MessageLookupByLibrary.simpleMessage(
            "Proximity to Public Transport"),
        "proximityToSchools":
            MessageLookupByLibrary.simpleMessage("Proximity to Schools"),
        "proximityToShoppingCenters": MessageLookupByLibrary.simpleMessage(
            "Proximity to Shopping Centers"),
        "putYourPropertyForRentInKarballaRealEstate":
            MessageLookupByLibrary.simpleMessage(
                "Put your property for rent in Karballa Real Estate!"),
        "rating": m6,
        "ratings": MessageLookupByLibrary.simpleMessage("Ratings"),
        "readyToExplore":
            MessageLookupByLibrary.simpleMessage("Ready to explore?"),
        "realEstateOffices":
            MessageLookupByLibrary.simpleMessage("Real Estate Offices"),
        "realEstates": MessageLookupByLibrary.simpleMessage("Real Estates"),
        "realStateOffices":
            MessageLookupByLibrary.simpleMessage("Real state offices"),
        "receptionArea": MessageLookupByLibrary.simpleMessage("Reception Area"),
        "recyclingServices":
            MessageLookupByLibrary.simpleMessage("Recycling Services"),
        "region": MessageLookupByLibrary.simpleMessage("Region"),
        "register": MessageLookupByLibrary.simpleMessage("Register"),
        "registerAsOffice":
            MessageLookupByLibrary.simpleMessage("Real Estate Company"),
        "registerAsUser": MessageLookupByLibrary.simpleMessage("User"),
        "registrationByPhoneNumber": MessageLookupByLibrary.simpleMessage(
            "Registration by phone number"),
        "rejected": MessageLookupByLibrary.simpleMessage("Rejected"),
        "rememberMe": MessageLookupByLibrary.simpleMessage("Remember Me"),
        "rent": MessageLookupByLibrary.simpleMessage("Rent"),
        "rentOutYourPropertyQuicklyWithOneClick":
            MessageLookupByLibrary.simpleMessage(
                "Rent out your property quickly <a>with one click</a>"),
        "rentalPrice": MessageLookupByLibrary.simpleMessage("Rental price"),
        "rented": MessageLookupByLibrary.simpleMessage("It was rented"),
        "requiredFieldsMissing":
            MessageLookupByLibrary.simpleMessage("Required Fields Missing"),
        "residentialComplexes":
            MessageLookupByLibrary.simpleMessage("Residential Complexes"),
        "restrooms": MessageLookupByLibrary.simpleMessage("Restrooms"),
        "rooftopDeck": MessageLookupByLibrary.simpleMessage("Rooftop Deck"),
        "saled": MessageLookupByLibrary.simpleMessage("Saled"),
        "saunaSteamRoom":
            MessageLookupByLibrary.simpleMessage("Sauna/Steam Room"),
        "scrollForMore":
            MessageLookupByLibrary.simpleMessage("Scroll for more"),
        "search": MessageLookupByLibrary.simpleMessage("Search"),
        "searchNow": MessageLookupByLibrary.simpleMessage("Search now"),
        "security24_7": MessageLookupByLibrary.simpleMessage("24/7 Security"),
        "securityServices":
            MessageLookupByLibrary.simpleMessage("Security Services"),
        "securitySystem":
            MessageLookupByLibrary.simpleMessage("Security System"),
        "selectArea": MessageLookupByLibrary.simpleMessage("Select area"),
        "selectDetailsAccurately": MessageLookupByLibrary.simpleMessage(
            "Select the area, purpose, type, and category accurately"),
        "selectTheTypeOfAdYouWantToAdd": MessageLookupByLibrary.simpleMessage(
            "Select the type of ad you want to add"),
        "selectedLocation":
            MessageLookupByLibrary.simpleMessage("Selected Location"),
        "sell": MessageLookupByLibrary.simpleMessage("Sell"),
        "settings": MessageLookupByLibrary.simpleMessage("Settings"),
        "sewageSystem": MessageLookupByLibrary.simpleMessage("Sewage System"),
        "shareLink": m7,
        "sharedGym": MessageLookupByLibrary.simpleMessage("Shared Gym"),
        "sharedPool": MessageLookupByLibrary.simpleMessage("Shared Pool"),
        "skip": MessageLookupByLibrary.simpleMessage("Skip"),
        "smartHomeFeatures":
            MessageLookupByLibrary.simpleMessage("Smart Home Features"),
        "snapchat": MessageLookupByLibrary.simpleMessage("Snapchat"),
        "socialMediaLinks":
            MessageLookupByLibrary.simpleMessage("Social Media Links"),
        "solarPower": MessageLookupByLibrary.simpleMessage("Solar Power"),
        "sold": MessageLookupByLibrary.simpleMessage("Sold"),
        "storageSpace": MessageLookupByLibrary.simpleMessage("Storage Space"),
        "submitReview": MessageLookupByLibrary.simpleMessage("Submit Review"),
        "success": MessageLookupByLibrary.simpleMessage("Success"),
        "swimmingPool": MessageLookupByLibrary.simpleMessage("Swimming Pool"),
        "tennisBasketballCourt":
            MessageLookupByLibrary.simpleMessage("Tennis/Basketball Court"),
        "termsOfAddition":
            MessageLookupByLibrary.simpleMessage("Terms of addition"),
        "tiktok": MessageLookupByLibrary.simpleMessage("TikTok"),
        "timeAgo": m8,
        "timeAgoDay": m9,
        "timeAgoHour": m10,
        "timeAgoMinute": m11,
        "trashCollection":
            MessageLookupByLibrary.simpleMessage("Trash Collection"),
        "twitter": MessageLookupByLibrary.simpleMessage("Twitter"),
        "update": MessageLookupByLibrary.simpleMessage("update"),
        "updateAd": MessageLookupByLibrary.simpleMessage("Update Ad"),
        "updateYourAppToTheLatestVersionToContinueUsing":
            MessageLookupByLibrary.simpleMessage(
                "Update your app to the latest version to continue using it."),
        "viewAll": MessageLookupByLibrary.simpleMessage("View all"),
        "walkInCloset": MessageLookupByLibrary.simpleMessage("Walk-in Closet"),
        "walkingJoggingTrails":
            MessageLookupByLibrary.simpleMessage("Walking/Jogging Trails"),
        "waterEfficientFixtures":
            MessageLookupByLibrary.simpleMessage("Water-Efficient Fixtures"),
        "waterSupply": MessageLookupByLibrary.simpleMessage("Water Supply"),
        "whatsapp": MessageLookupByLibrary.simpleMessage("Whatsapp"),
        "whatsappChat": MessageLookupByLibrary.simpleMessage("Whatsapp Chat"),
        "whatsappMessage": m12,
        "wheelchairAccessibility":
            MessageLookupByLibrary.simpleMessage("Wheelchair Accessibility"),
        "whereIsTheLocation": MessageLookupByLibrary.simpleMessage(
            "Where is the <a>location</a>?"),
        "whyDoYouWantToDeleteThisAd": MessageLookupByLibrary.simpleMessage(
            "Why do you want to delete this ad?"),
        "writeInSimpleArabic": MessageLookupByLibrary.simpleMessage(
            "Please write in simple and clear Arabic language"),
        "yes": MessageLookupByLibrary.simpleMessage("Yes"),
        "youHaveNoNotificationsYet": MessageLookupByLibrary.simpleMessage(
            "You have no notifications yet"),
        "yourPropertyHasBeenSuccessfullyAdded":
            MessageLookupByLibrary.simpleMessage(
                "Your property has been successfully added"),
        "youtube": MessageLookupByLibrary.simpleMessage("YouTube")
      };
}
