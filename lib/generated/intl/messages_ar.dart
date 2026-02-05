// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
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
  String get localeName => 'ar';

  static String m0(errCode, err) => "خطأ: ${errCode}, ${err}";

  static String m1(errCode) => "خطأ ${errCode}";

  static String m2(location) => "${location} بعيد عن موقعك";

  static String m3(phoneNumber) =>
      "أدخل الأرقام الأربعة التي تم إرسالها إلى رقم هاتفك <a>${phoneNumber}</a>";

  static String m4(userName) => "مرحبًا\n<a>${userName}</a>";

  static String m5(price) => "${price} <a>/شهر</a>";

  static String m6(ratingCount) => "${ratingCount} تقييم";

  static String m7(productId) =>
      "اطلع على هذا الإعلان https://karblarealestate.com/product/${productId}";

  static String m8(count) =>
      "${Intl.plural(count, zero: 'الآن', one: 'منذ ثانية واحدة', two: 'منذ ثانيتين', other: 'منذ ${count} ثوانٍ')}";

  static String m9(count) =>
      "${Intl.plural(count, one: 'منذ يوم واحد', two: 'منذ يومين', other: 'منذ ${count} أيام')}";

  static String m10(count) =>
      "${Intl.plural(count, one: 'منذ ساعة واحدة', two: 'منذ ساعتين', other: 'منذ ${count} ساعات')}";

  static String m11(count) =>
      "${Intl.plural(count, one: 'منذ دقيقة واحدة', two: 'منذ دقيقتين', other: 'منذ ${count} دقائق')}";

  static String m12(description, price, id) =>
      "مرحبًا، أنا مهتم بالعقار *${description}* المعروض بسعر *${price} دينار عراقي*. هل يمكنك تقديم المزيد من التفاصيل؟\nhttps://karblarealestate.com/product/${id}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "ErrorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
            "بيانات غير صالحة، يرجى المحاولة مرة أخرى."),
        "ErrorHandler_badRequestError": MessageLookupByLibrary.simpleMessage(
            "طلب خاطئ. حاول مرة أخرى لاحقًا."),
        "ErrorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
            "خطأ في التخزين المؤقت، حاول مرة أخرى لاحقًا."),
        "ErrorHandler_conflictError": MessageLookupByLibrary.simpleMessage(
            "تم العثور على تعارض، حاول مرة أخرى لاحقًا."),
        "ErrorHandler_connectionError":
            MessageLookupByLibrary.simpleMessage("فشل الاتصال بالخادم."),
        "ErrorHandler_connectionTimeout":
            MessageLookupByLibrary.simpleMessage("انتهت مهلة الاتصال بالخادم."),
        "ErrorHandler_connectionToServerFailed":
            MessageLookupByLibrary.simpleMessage(
                "فشل الاتصال بالخادم بسبب مشاكل في الشبكة."),
        "ErrorHandler_defaultError": MessageLookupByLibrary.simpleMessage(
            "حدث خطأ ما، حاول مرة أخرى لاحقًا."),
        "ErrorHandler_forbiddenError": MessageLookupByLibrary.simpleMessage(
            "طلب ممنوع. حاول مرة أخرى لاحقًا."),
        "ErrorHandler_internalServerError":
            MessageLookupByLibrary.simpleMessage(
                "حدث خطأ ما، حاول مرة أخرى لاحقًا."),
        "ErrorHandler_methodNotAllowedError":
            MessageLookupByLibrary.simpleMessage(
                "غير مدعوم، يرجى المحاولة مرة أخرى لاحقًا."),
        "ErrorHandler_movedPermanently":
            MessageLookupByLibrary.simpleMessage("هذا الرابط لم يعد متاحًا."),
        "ErrorHandler_multipleChoices":
            MessageLookupByLibrary.simpleMessage("اختر خيارًا للاستمرار."),
        "ErrorHandler_noContent":
            MessageLookupByLibrary.simpleMessage("نجاح ولكن لا يوجد محتوى."),
        "ErrorHandler_noInternetError": MessageLookupByLibrary.simpleMessage(
            "يرجى التحقق من اتصال الإنترنت لديك."),
        "ErrorHandler_notFoundError": MessageLookupByLibrary.simpleMessage(
            "الرابط غير موجود، حاول مرة أخرى لاحقًا."),
        "ErrorHandler_paymentRequired":
            MessageLookupByLibrary.simpleMessage("الدفع مطلوب."),
        "ErrorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
            "إعادة توجيه دائمة، لن يتغير الأسلوب والجسم."),
        "ErrorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
            "انتهت مهلة الاستقبال في الاتصال بالخادم."),
        "ErrorHandler_requestError":
            MessageLookupByLibrary.simpleMessage("تم إلغاء الطلب إلى الخادم."),
        "ErrorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
            "انتهت مهلة الإرسال في الاتصال بالخادم."),
        "ErrorHandler_serviceUnavailable":
            MessageLookupByLibrary.simpleMessage("الخادم تحت الصيانة."),
        "ErrorHandler_somethingWentWrong":
            MessageLookupByLibrary.simpleMessage("حدث خطأ ما"),
        "ErrorHandler_success": MessageLookupByLibrary.simpleMessage("نجاح"),
        "ErrorHandler_timeoutError": MessageLookupByLibrary.simpleMessage(
            "انتهت المهلة، حاول مرة أخرى لاحقًا."),
        "ErrorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
            "عدد كبير جدًا من الطلبات. يرجى المحاولة مرة أخرى لاحقًا."),
        "ErrorHandler_unauthorizedError": MessageLookupByLibrary.simpleMessage(
            "المستخدم غير مصرح له، حاول مرة أخرى لاحقًا."),
        "ErrorHandler_unavailableForLegalReasons":
            MessageLookupByLibrary.simpleMessage(
                "تم حظر الوصول إلى هذا المورد لأسباب قانونية."),
        "ErrorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
            "حدث خطأ ما، حاول مرة أخرى لاحقًا."),
        "ErrorHandler_unknownErrorOccurred":
            MessageLookupByLibrary.simpleMessage("حدث خطأ غير معروف."),
        "ErrorHandler_unprocessableContentError":
            MessageLookupByLibrary.simpleMessage(
                "بيانات غير قابلة للمعالجة، تحقق منها وحاول مرة أخرى."),
        "ErrorWidgets_errorCode":
            MessageLookupByLibrary.simpleMessage("رمز الخطأ"),
        "ErrorWidgets_errorContext":
            MessageLookupByLibrary.simpleMessage("سياق الخطأ"),
        "ErrorWidgets_errorOccurred":
            MessageLookupByLibrary.simpleMessage("حدث خطأ!"),
        "ErrorWidgets_errorSummary":
            MessageLookupByLibrary.simpleMessage("ملخص الخطأ"),
        "ErrorWidgets_exception":
            MessageLookupByLibrary.simpleMessage("استثناء"),
        "GeneralMessages_error": m0,
        "GeneralMessages_noImageAvailable":
            MessageLookupByLibrary.simpleMessage("لا توجد صورة متاحة"),
        "GeneralMessages_stateError": m1,
        "NoInternetWidget_checkInternetConnection":
            MessageLookupByLibrary.simpleMessage(
                "هناك خطأ في الاتصال، يرجى المحاولة مرة أخرى بعد قليل"),
        "NoInternetWidget_noInternetConnection":
            MessageLookupByLibrary.simpleMessage("لا يوجد اتصال بالإنترنت"),
        "aboutUs": MessageLookupByLibrary.simpleMessage("من نحن"),
        "addAnAd": MessageLookupByLibrary.simpleMessage("أضافة اعلان"),
        "addImages": MessageLookupByLibrary.simpleMessage("اضافة صور"),
        "addMore": MessageLookupByLibrary.simpleMessage("إضافة المزيد"),
        "addPhotosOfYourProperty":
            MessageLookupByLibrary.simpleMessage("أضف <a>صورًا</a> لعقارك"),
        "addVideo": MessageLookupByLibrary.simpleMessage("اضافة فيديو"),
        "addYourReview": MessageLookupByLibrary.simpleMessage("أضف تقييمك"),
        "address": MessageLookupByLibrary.simpleMessage("العنوان"),
        "airConditioning": MessageLookupByLibrary.simpleMessage("التكييف"),
        "almostDoneContinueFillingOutTheInformation":
            MessageLookupByLibrary.simpleMessage(
                "اقتربنا من الانتهاء. تابع ملء المعلومات"),
        "alreadyHaveAnAccount": MessageLookupByLibrary.simpleMessage(
            "هل لديك حساب بالفعل؟ <a>تسجيل الدخول</a>"),
        "approved": MessageLookupByLibrary.simpleMessage("مقبول"),
        "areYouSureYouWantToCloseTheApp": MessageLookupByLibrary.simpleMessage(
            "هل أنت متأكد أنك تريد إغلاق التطبيق؟"),
        "areYouSureYouWantToDeleteYourAccount":
            MessageLookupByLibrary.simpleMessage(
                "هل أنت متأكد أنك تريد حذف حسابك؟"),
        "awayFromYourLocation": m2,
        "balcony": MessageLookupByLibrary.simpleMessage("شرفة"),
        "balconyTerrace": MessageLookupByLibrary.simpleMessage("شرفة / تراس"),
        "bathroom": MessageLookupByLibrary.simpleMessage("حمام"),
        "bbqArea": MessageLookupByLibrary.simpleMessage("منطقة شواء"),
        "beTheFirstToReviewThisProperty":
            MessageLookupByLibrary.simpleMessage("كن أول من يراجع هذا العقار"),
        "bedroom": MessageLookupByLibrary.simpleMessage("غرفة نوم"),
        "bestConstructionCompanies":
            MessageLookupByLibrary.simpleMessage("أفضل شركات البناء"),
        "bikeStorage": MessageLookupByLibrary.simpleMessage("موقف دراجات"),
        "bookmarks": MessageLookupByLibrary.simpleMessage("الإشارات المرجعية"),
        "breif": MessageLookupByLibrary.simpleMessage("ملخص"),
        "cableTV": MessageLookupByLibrary.simpleMessage("التلفزيون الكابلي"),
        "cafeteria": MessageLookupByLibrary.simpleMessage("كافتيريا"),
        "call": MessageLookupByLibrary.simpleMessage("اتصل"),
        "callNow": MessageLookupByLibrary.simpleMessage("اتصل الآن"),
        "callNowOnWhatsapp":
            MessageLookupByLibrary.simpleMessage("اتصل الآن على واتساب"),
        "carChargingStations": MessageLookupByLibrary.simpleMessage(
            "محطات شحن السيارات الكهربائية"),
        "categories": MessageLookupByLibrary.simpleMessage("الفئات"),
        "changePassRequestSuccess": MessageLookupByLibrary.simpleMessage(
            "تم إرسال طلب تغيير كلمة المرور إلى المسؤولين، وسيتواصلون معك قريبًا"),
        "changePassword":
            MessageLookupByLibrary.simpleMessage("Change Password"),
        "changeStatus": MessageLookupByLibrary.simpleMessage("تغيير الحالة"),
        "changedMyMind": MessageLookupByLibrary.simpleMessage("غيرت رأيي"),
        "checkOutThisAd":
            MessageLookupByLibrary.simpleMessage("اطلع على هذا الإعلان"),
        "clubhouse": MessageLookupByLibrary.simpleMessage("نادي اجتماعي"),
        "communityGarden":
            MessageLookupByLibrary.simpleMessage("حديقة مجتمعية"),
        "conciergeService":
            MessageLookupByLibrary.simpleMessage("خدمة كونسيرج"),
        "conferenceRooms": MessageLookupByLibrary.simpleMessage("غرف اجتماعات"),
        "confirm": MessageLookupByLibrary.simpleMessage("تأكيد"),
        "constructionCompanies":
            MessageLookupByLibrary.simpleMessage("شركات البناء"),
        "contactUs": MessageLookupByLibrary.simpleMessage("اتصل بنا"),
        "continueAsAGuest": MessageLookupByLibrary.simpleMessage("تابع كضيف"),
        "continueBtn": MessageLookupByLibrary.simpleMessage("متابعة"),
        "createAdFormIndividuals":
            MessageLookupByLibrary.simpleMessage("نموذج اضافة اعلان (افراد)"),
        "deleteAccount": MessageLookupByLibrary.simpleMessage("حذف الحساب"),
        "deleteAd": MessageLookupByLibrary.simpleMessage("حذف الإعلان"),
        "didntReceiveTheVerificationCoderesendTheVerificationCode":
            MessageLookupByLibrary.simpleMessage(
                "لم تستلم رمز التحقق؟ <a>أعد إرسال رمز التحقق</a>"),
        "dogPark": MessageLookupByLibrary.simpleMessage("حديقة للكلاب"),
        "dontHaveAnAccount": MessageLookupByLibrary.simpleMessage(
            "ليس لديك حساب؟ <a>سجل كمستخدم</a> أو <b>سجل كشركة عقارية</b> أو <c>تابع كضيف</c>"),
        "electricity": MessageLookupByLibrary.simpleMessage("الكهرباء"),
        "elevator": MessageLookupByLibrary.simpleMessage("مصعد"),
        "email": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
        "energyEfficientAppliances":
            MessageLookupByLibrary.simpleMessage("أجهزة موفرة للطاقة"),
        "engineeringOffices":
            MessageLookupByLibrary.simpleMessage("المكاتب الهندسية"),
        "enterBasicDetails": MessageLookupByLibrary.simpleMessage(
            "اكتب المنطقة والغرض والنوع والتفاصيل"),
        "enterConfirmationCode":
            MessageLookupByLibrary.simpleMessage("أدخل رمز التأكيد"),
        "enterPriceCorrectly": MessageLookupByLibrary.simpleMessage(
            "اكتب السعر بالشكل الصحيح (خانة اختيارية)"),
        "enterThe4NumbersThatWereSentToYourPhone": m3,
        "enterTheCode": MessageLookupByLibrary.simpleMessage("أدخل الرمز"),
        "enterYoutubeLinkHere":
            MessageLookupByLibrary.simpleMessage("ادخل رابط اليوتيوب هنا"),
        "environmentFacilities":
            MessageLookupByLibrary.simpleMessage("البيئة/المرافق"),
        "error": MessageLookupByLibrary.simpleMessage("خطأ"),
        "evaluations": MessageLookupByLibrary.simpleMessage("التقييمات"),
        "eventSpaces": MessageLookupByLibrary.simpleMessage("مساحات للفعاليات"),
        "facebook": MessageLookupByLibrary.simpleMessage("فيسبوك"),
        "featured": MessageLookupByLibrary.simpleMessage("مميز"),
        "featuredAd": MessageLookupByLibrary.simpleMessage("إعلان مميز"),
        "featuredAds":
            MessageLookupByLibrary.simpleMessage("الإعلانات المميزة"),
        "fencedYard": MessageLookupByLibrary.simpleMessage("ساحة مسورة"),
        "findAHomeApartment":
            MessageLookupByLibrary.simpleMessage("ابحث عن منزل أو شقة"),
        "findTheBestOptionForYourFutureHome":
            MessageLookupByLibrary.simpleMessage(
                "ابحث عن الخيار الأمثل <a>لمنزلك المستقبلي</a>"),
        "findTheBestPlaceToStayAtAGoodPrice":
            MessageLookupByLibrary.simpleMessage(
                "العثور على أفضل مكان للبقاء فيه <a>بسعر جيد</a>"),
        "finish": MessageLookupByLibrary.simpleMessage("إنهاء"),
        "fireplace": MessageLookupByLibrary.simpleMessage("مدفأة"),
        "firstName": MessageLookupByLibrary.simpleMessage("الاسم الأول"),
        "forgot": MessageLookupByLibrary.simpleMessage("نسيت كلمة المرور"),
        "forgotPassword":
            MessageLookupByLibrary.simpleMessage("نسيت كلمة المرور؟"),
        "fullyFurnished": MessageLookupByLibrary.simpleMessage("مفروش بالكامل"),
        "gardenYard": MessageLookupByLibrary.simpleMessage("حديقة / ساحة"),
        "gasSupply": MessageLookupByLibrary.simpleMessage("إمدادات الغاز"),
        "gatedCommunity": MessageLookupByLibrary.simpleMessage("مجتمع مسور"),
        "greenBuildingCertification": MessageLookupByLibrary.simpleMessage(
            "شهادة البناء الأخضر (LEED، ENERGY STAR)"),
        "gymFitnessCenter": MessageLookupByLibrary.simpleMessage(
            "صالة رياضية / مركز لياقة بدنية"),
        "heating": MessageLookupByLibrary.simpleMessage("التدفئة"),
        "hello": m4,
        "helloFillInTheDetailsOfYourProperty":
            MessageLookupByLibrary.simpleMessage(
                "مرحبًا، قم بملء تفاصيل <a>عقارك</a>"),
        "highSpeedInternet":
            MessageLookupByLibrary.simpleMessage("إنترنت عالي السرعة"),
        "home": MessageLookupByLibrary.simpleMessage("الرئيسية"),
        "homeOffice": MessageLookupByLibrary.simpleMessage("مكتب منزلي"),
        "homeTheater": MessageLookupByLibrary.simpleMessage("سينما منزلية"),
        "includePropertyImagesOnly": MessageLookupByLibrary.simpleMessage(
            "ضع صور تخص العقار فقط (خانة اختيارية)"),
        "indoorPool": MessageLookupByLibrary.simpleMessage("مسبح داخلي"),
        "instagram": MessageLookupByLibrary.simpleMessage("إنستغرام"),
        "internetWiFi":
            MessageLookupByLibrary.simpleMessage("الإنترنت / الواي فاي"),
        "invalidPhoneNumber":
            MessageLookupByLibrary.simpleMessage("رقم الجوال غير صالح"),
        "iqd": MessageLookupByLibrary.simpleMessage("د.ع"),
        "karballa": MessageLookupByLibrary.simpleMessage("كربلاء"),
        "kitchen": MessageLookupByLibrary.simpleMessage("مطبخ"),
        "language": MessageLookupByLibrary.simpleMessage("اللغة"),
        "lastName": MessageLookupByLibrary.simpleMessage("اسم العائلة"),
        "laundryRoom": MessageLookupByLibrary.simpleMessage("غرفة غسيل"),
        "legalDivisions":
            MessageLookupByLibrary.simpleMessage("الشعب القانونية"),
        "livingRoom": MessageLookupByLibrary.simpleMessage("غرفة معيشة"),
        "location": MessageLookupByLibrary.simpleMessage("الموقع"),
        "locationAndUtilities":
            MessageLookupByLibrary.simpleMessage("الموقع والخدمات"),
        "locationPermissionIsDenied": MessageLookupByLibrary.simpleMessage(
            "تم رفض إذن الوصول إلى الموقع."),
        "locationServiceIsDisabled":
            MessageLookupByLibrary.simpleMessage("خدمة الموقع معطلة."),
        "login": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
        "logout": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
        "mentionAreaSize":
            MessageLookupByLibrary.simpleMessage("اذكر تفاصيل مثل المساحة"),
        "modernKitchen": MessageLookupByLibrary.simpleMessage("مطبخ حديث"),
        "month": MessageLookupByLibrary.simpleMessage("شهر"),
        "myAds": MessageLookupByLibrary.simpleMessage("إعلاناتي"),
        "newVersionUpdate": MessageLookupByLibrary.simpleMessage("تحديث جديد"),
        "next": MessageLookupByLibrary.simpleMessage("التالي"),
        "no": MessageLookupByLibrary.simpleMessage("لا"),
        "noReviews": MessageLookupByLibrary.simpleMessage("لا توجد مراجعات"),
        "noUnitsFound":
            MessageLookupByLibrary.simpleMessage("لم يتم العثور على وحدات"),
        "noiseReductionFeatures":
            MessageLookupByLibrary.simpleMessage("ميزات تقليل الضوضاء"),
        "normalAd": MessageLookupByLibrary.simpleMessage("إعلان عادي"),
        "notifications": MessageLookupByLibrary.simpleMessage("الاشعارات"),
        "officeAddress":
            MessageLookupByLibrary.simpleMessage("عنوان الشركة العقارية"),
        "officeName":
            MessageLookupByLibrary.simpleMessage("اسم الشركة العقارية"),
        "others": MessageLookupByLibrary.simpleMessage("أخرى"),
        "outdoorSeating":
            MessageLookupByLibrary.simpleMessage("منطقة جلوس خارجية"),
        "ownershipType": MessageLookupByLibrary.simpleMessage("نوع الملكية"),
        "parking": MessageLookupByLibrary.simpleMessage(
            "موقف سيارات (مرآب، ممر خاص، مغطى)"),
        "parkingLot": MessageLookupByLibrary.simpleMessage("موقف سيارات"),
        "password": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
        "passwordConfirmation":
            MessageLookupByLibrary.simpleMessage("تأكيد كلمة المرور"),
        "passwordMustBeAtLeast8Characters":
            MessageLookupByLibrary.simpleMessage(
                "يجب أن تكون كلمة المرور مكونة من 8 أحرف على الأقل"),
        "passwordsDoNotMatch":
            MessageLookupByLibrary.simpleMessage("كلمات المرور غير متطابقة"),
        "passwordsDoesNotMatch":
            MessageLookupByLibrary.simpleMessage("Passwords does not match"),
        "pending": MessageLookupByLibrary.simpleMessage("قيد المراجعة"),
        "perMonth": MessageLookupByLibrary.simpleMessage("شهريًا"),
        "personalAccount": MessageLookupByLibrary.simpleMessage("الحساب شخصي"),
        "petFriendlyFeatures": MessageLookupByLibrary.simpleMessage(
            "ميزات مناسبة للحيوانات الأليفة"),
        "phoneNumber": MessageLookupByLibrary.simpleMessage("رقم الهاتف"),
        "phoneNumberAlreadyRegistered":
            MessageLookupByLibrary.simpleMessage("رقم الهاتف مسجل بالفعل"),
        "pinIsIncorrect":
            MessageLookupByLibrary.simpleMessage("الرمز غير صحيح"),
        "pinterest": MessageLookupByLibrary.simpleMessage("بينترست"),
        "playground": MessageLookupByLibrary.simpleMessage("ملعب"),
        "pleaseConfirmYourNewPassword": MessageLookupByLibrary.simpleMessage(
            "Please confirm your new password"),
        "pleaseConfirmYourPassword":
            MessageLookupByLibrary.simpleMessage("يرجى تأكيد كلمة المرور"),
        "pleaseEnter": MessageLookupByLibrary.simpleMessage("يرجى إدخال"),
        "pleaseEnterAValidEmail": MessageLookupByLibrary.simpleMessage(
            "يرجى إدخال بريد إلكتروني صالح"),
        "pleaseEnterAValidPhoneNumber":
            MessageLookupByLibrary.simpleMessage("يرجى إدخال رقم هاتف صالح"),
        "pleaseEnterTheActivationCode":
            MessageLookupByLibrary.simpleMessage("يرجى إدخال رمز التفعيل"),
        "pleaseEnterValidPhoneNumber":
            MessageLookupByLibrary.simpleMessage("يرجى إدخال رقم هاتف صحيح"),
        "pleaseEnterYourEmail":
            MessageLookupByLibrary.simpleMessage("يرجى إدخال بريدك الإلكتروني"),
        "pleaseEnterYourFirstName":
            MessageLookupByLibrary.simpleMessage("يرجى إدخال اسمك الأول"),
        "pleaseEnterYourLastName":
            MessageLookupByLibrary.simpleMessage("يرجى إدخال اسم العائلة"),
        "pleaseEnterYourNewPassword": MessageLookupByLibrary.simpleMessage(
            "Please enter your new password"),
        "pleaseEnterYourPassword": MessageLookupByLibrary.simpleMessage(
            "يرجى إدخال كلمة المرور الخاصة بك"),
        "pleaseEnterYourPhoneNumber":
            MessageLookupByLibrary.simpleMessage("يرجى إدخال رقم هاتفك"),
        "price": MessageLookupByLibrary.simpleMessage("السعر"),
        "priceMustBeAdded":
            MessageLookupByLibrary.simpleMessage("يجب إضافة السعر"),
        "priceMustBeGreaterThanZero": MessageLookupByLibrary.simpleMessage(
            "يجب أن يكون السعر أكبر من الصفر"),
        "pricePerMonth": m5,
        "privateBeachAccess":
            MessageLookupByLibrary.simpleMessage("وصول خاص إلى الشاطئ"),
        "propertyDescription":
            MessageLookupByLibrary.simpleMessage("وصف العقار"),
        "propertyDescriptionMustBeAdded":
            MessageLookupByLibrary.simpleMessage("يجب إضافة وصف العقار"),
        "propertyDetails":
            MessageLookupByLibrary.simpleMessage("تفاصيل العقار"),
        "propertyImages": MessageLookupByLibrary.simpleMessage("صور العقار"),
        "propertyImagesMustBeAdded":
            MessageLookupByLibrary.simpleMessage("يجب إضافة صور العقار"),
        "propertyType": MessageLookupByLibrary.simpleMessage("نوع العقار"),
        "proximityToHospitals":
            MessageLookupByLibrary.simpleMessage("القرب من المستشفيات"),
        "proximityToParks":
            MessageLookupByLibrary.simpleMessage("القرب من الحدائق"),
        "proximityToPublicTransport":
            MessageLookupByLibrary.simpleMessage("القرب من وسائل النقل العام"),
        "proximityToSchools":
            MessageLookupByLibrary.simpleMessage("القرب من المدارس"),
        "proximityToShoppingCenters":
            MessageLookupByLibrary.simpleMessage("القرب من مراكز التسوق"),
        "putYourPropertyForRentInKarballaRealEstate":
            MessageLookupByLibrary.simpleMessage(
                "ضع عقارك للإيجار في عقارات كربلاء!"),
        "rating": m6,
        "ratings": MessageLookupByLibrary.simpleMessage("تقييمات"),
        "readyToExplore":
            MessageLookupByLibrary.simpleMessage("هل أنت مستعد للاستكشاف؟"),
        "realEstateOffices":
            MessageLookupByLibrary.simpleMessage("مكاتب عقارية"),
        "realEstates": MessageLookupByLibrary.simpleMessage("العقارات"),
        "realStateOffices":
            MessageLookupByLibrary.simpleMessage("المكاتب العقارية"),
        "receptionArea": MessageLookupByLibrary.simpleMessage("منطقة استقبال"),
        "recyclingServices":
            MessageLookupByLibrary.simpleMessage("خدمات إعادة التدوير"),
        "region": MessageLookupByLibrary.simpleMessage("المنطقة"),
        "register": MessageLookupByLibrary.simpleMessage("تسجيل"),
        "registerAsOffice": MessageLookupByLibrary.simpleMessage("شركة عقارية"),
        "registerAsUser": MessageLookupByLibrary.simpleMessage("مستخدم"),
        "registrationByPhoneNumber":
            MessageLookupByLibrary.simpleMessage("التسجيل باستخدام رقم الهاتف"),
        "rejected": MessageLookupByLibrary.simpleMessage("مرفوض"),
        "rememberMe": MessageLookupByLibrary.simpleMessage("تذكرني"),
        "rent": MessageLookupByLibrary.simpleMessage("إيجار"),
        "rentOutYourPropertyQuicklyWithOneClick":
            MessageLookupByLibrary.simpleMessage(
                "تأجير الممتلكات الخاصة بك بسرعة <a>بنقرة واحدة</a>"),
        "rentalPrice": MessageLookupByLibrary.simpleMessage("سعر الإيجار"),
        "rented": MessageLookupByLibrary.simpleMessage("تم تأجيره"),
        "residentialComplexes":
            MessageLookupByLibrary.simpleMessage("المجمعات السكنية"),
        "restrooms": MessageLookupByLibrary.simpleMessage("دورات مياه"),
        "rooftopDeck": MessageLookupByLibrary.simpleMessage("سطح علوي"),
        "saled": MessageLookupByLibrary.simpleMessage("تم البيع"),
        "saunaSteamRoom":
            MessageLookupByLibrary.simpleMessage("ساونا / غرفة بخار"),
        "scrollForMore": MessageLookupByLibrary.simpleMessage("اسحب للمزيد"),
        "search": MessageLookupByLibrary.simpleMessage("بحث"),
        "searchNow": MessageLookupByLibrary.simpleMessage("ابحث الآن"),
        "security24_7": MessageLookupByLibrary.simpleMessage("أمن 24/7"),
        "securityServices": MessageLookupByLibrary.simpleMessage("خدمات أمنية"),
        "securitySystem": MessageLookupByLibrary.simpleMessage("نظام أمني"),
        "selectArea": MessageLookupByLibrary.simpleMessage("تحديد المنطقة"),
        "selectDetailsAccurately": MessageLookupByLibrary.simpleMessage(
            "حدد المنطقة والغرض والنوع والنوع بشكل دقيق"),
        "selectTheTypeOfAdYouWantToAdd": MessageLookupByLibrary.simpleMessage(
            "حدد نوع الإعلان الذي تريد إضافته"),
        "selectedLocation":
            MessageLookupByLibrary.simpleMessage("الموقع المحدد"),
        "sell": MessageLookupByLibrary.simpleMessage("بيع"),
        "settings": MessageLookupByLibrary.simpleMessage("الإعدادات"),
        "sewageSystem":
            MessageLookupByLibrary.simpleMessage("نظام الصرف الصحي"),
        "shareLink": m7,
        "sharedGym": MessageLookupByLibrary.simpleMessage("صالة رياضية مشتركة"),
        "sharedPool": MessageLookupByLibrary.simpleMessage("مسبح مشترك"),
        "skip": MessageLookupByLibrary.simpleMessage("تخطى"),
        "smartHomeFeatures":
            MessageLookupByLibrary.simpleMessage("ميزات المنزل الذكي"),
        "snapchat": MessageLookupByLibrary.simpleMessage("سناب شات"),
        "socialMediaLinks": MessageLookupByLibrary.simpleMessage(
            "روابط وسائل التواصل الاجتماعي"),
        "solarPower": MessageLookupByLibrary.simpleMessage("الطاقة الشمسية"),
        "sold": MessageLookupByLibrary.simpleMessage("مباع"),
        "storageSpace": MessageLookupByLibrary.simpleMessage("مساحة تخزين"),
        "submitReview": MessageLookupByLibrary.simpleMessage("إرسال التقييم"),
        "success": MessageLookupByLibrary.simpleMessage("نجاح"),
        "swimmingPool": MessageLookupByLibrary.simpleMessage("مسبح"),
        "tennisBasketballCourt":
            MessageLookupByLibrary.simpleMessage("ملعب تنس / كرة سلة"),
        "termsOfAddition": MessageLookupByLibrary.simpleMessage("شروط الإضافة"),
        "tiktok": MessageLookupByLibrary.simpleMessage("تيك توك"),
        "timeAgo": m8,
        "timeAgoDay": m9,
        "timeAgoHour": m10,
        "timeAgoMinute": m11,
        "trashCollection": MessageLookupByLibrary.simpleMessage("جمع النفايات"),
        "twitter": MessageLookupByLibrary.simpleMessage("تويتر"),
        "update": MessageLookupByLibrary.simpleMessage("تحديث"),
        "updateAd": MessageLookupByLibrary.simpleMessage("تحديث الإعلان"),
        "updateYourAppToTheLatestVersionToContinueUsing":
            MessageLookupByLibrary.simpleMessage(
                "قم بتحديث التطبيق للنسخة الحديثة للمتابعة"),
        "viewAll": MessageLookupByLibrary.simpleMessage("عرض الكل"),
        "walkInCloset":
            MessageLookupByLibrary.simpleMessage("خزانة ملابس واسعة"),
        "walkingJoggingTrails":
            MessageLookupByLibrary.simpleMessage("مسارات مشي / جري"),
        "waterEfficientFixtures":
            MessageLookupByLibrary.simpleMessage("تركيبات موفرة للمياه"),
        "waterSupply": MessageLookupByLibrary.simpleMessage("إمدادات المياه"),
        "whatsapp": MessageLookupByLibrary.simpleMessage("واتساب"),
        "whatsappChat": MessageLookupByLibrary.simpleMessage("محادثة واتساب"),
        "whatsappMessage": m12,
        "wheelchairAccessibility": MessageLookupByLibrary.simpleMessage(
            "إمكانية الوصول للكراسي المتحركة"),
        "whereIsTheLocation":
            MessageLookupByLibrary.simpleMessage("أين يقع <a>الموقع</a>؟"),
        "whyDoYouWantToDeleteThisAd":
            MessageLookupByLibrary.simpleMessage("لماذا تريد حذف هذا الإعلان؟"),
        "writeInSimpleArabic": MessageLookupByLibrary.simpleMessage(
            "يرجى الكتابة بلغة عربية مبسطة وواضحة"),
        "yes": MessageLookupByLibrary.simpleMessage("نعم"),
        "youHaveNoNotificationsYet": MessageLookupByLibrary.simpleMessage(
            "ليس لديك أي إشعارات حتى الآن"),
        "yourPropertyHasBeenSuccessfullyAdded":
            MessageLookupByLibrary.simpleMessage("تمت إضافة عقارك بنجاح"),
        "youtube": MessageLookupByLibrary.simpleMessage("يوتيوب")
      };
}
