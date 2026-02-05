// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `success`
  String get ErrorHandler_success {
    return Intl.message(
      'success',
      name: 'ErrorHandler_success',
      desc: 'Message shown when an operation is successful.',
      args: [],
    );
  }

  /// `bad request. try again later`
  String get ErrorHandler_badRequestError {
    return Intl.message(
      'bad request. try again later',
      name: 'ErrorHandler_badRequestError',
      desc: 'Error message for a bad request from the user.',
      args: [],
    );
  }

  /// `success with not content`
  String get ErrorHandler_noContent {
    return Intl.message(
      'success with not content',
      name: 'ErrorHandler_noContent',
      desc: 'Message for successful request with no content.',
      args: [],
    );
  }

  /// `Choose an option to continue`
  String get ErrorHandler_multipleChoices {
    return Intl.message(
      'Choose an option to continue',
      name: 'ErrorHandler_multipleChoices',
      desc: 'Message shown when multiple choices are available.',
      args: [],
    );
  }

  /// `This URL is no longer available`
  String get ErrorHandler_movedPermanently {
    return Intl.message(
      'This URL is no longer available',
      name: 'ErrorHandler_movedPermanently',
      desc: 'Message for permanently moved resources.',
      args: [],
    );
  }

  /// `forbidden request. try again later`
  String get ErrorHandler_forbiddenError {
    return Intl.message(
      'forbidden request. try again later',
      name: 'ErrorHandler_forbiddenError',
      desc: 'Error message for forbidden requests.',
      args: [],
    );
  }

  /// `user unauthorized, try again later`
  String get ErrorHandler_unauthorizedError {
    return Intl.message(
      'user unauthorized, try again later',
      name: 'ErrorHandler_unauthorizedError',
      desc: 'Error message for unauthorized access.',
      args: [],
    );
  }

  /// `Payment Required`
  String get ErrorHandler_paymentRequired {
    return Intl.message(
      'Payment Required',
      name: 'ErrorHandler_paymentRequired',
      desc: 'Message shown when payment is required for access.',
      args: [],
    );
  }

  /// `unprocessable data, check it and try again`
  String get ErrorHandler_unprocessableContentError {
    return Intl.message(
      'unprocessable data, check it and try again',
      name: 'ErrorHandler_unprocessableContentError',
      desc: 'Error message for unprocessable content or invalid data.',
      args: [],
    );
  }

  /// `Invalid data, please try again`
  String get ErrorHandler_badGateway {
    return Intl.message(
      'Invalid data, please try again',
      name: 'ErrorHandler_badGateway',
      desc: 'Error message for invalid gateway data.',
      args: [],
    );
  }

  /// `Server is under maintenance`
  String get ErrorHandler_serviceUnavailable {
    return Intl.message(
      'Server is under maintenance',
      name: 'ErrorHandler_serviceUnavailable',
      desc: 'Message for when the server is unavailable due to maintenance.',
      args: [],
    );
  }

  /// `url not found, try again later`
  String get ErrorHandler_notFoundError {
    return Intl.message(
      'url not found, try again later',
      name: 'ErrorHandler_notFoundError',
      desc: 'Message for when the requested URL is not found.',
      args: [],
    );
  }

  /// `conflict found, try again later`
  String get ErrorHandler_conflictError {
    return Intl.message(
      'conflict found, try again later',
      name: 'ErrorHandler_conflictError',
      desc: 'Message shown when there is a conflict in the request.',
      args: [],
    );
  }

  /// `some thing went wrong, try again later`
  String get ErrorHandler_internalServerError {
    return Intl.message(
      'some thing went wrong, try again later',
      name: 'ErrorHandler_internalServerError',
      desc: 'Error message for internal server errors.',
      args: [],
    );
  }

  /// `some thing went wrong, try again later`
  String get ErrorHandler_unknownError {
    return Intl.message(
      'some thing went wrong, try again later',
      name: 'ErrorHandler_unknownError',
      desc: 'Message for any unknown errors that occur.',
      args: [],
    );
  }

  /// `time out, try again late`
  String get ErrorHandler_timeoutError {
    return Intl.message(
      'time out, try again late',
      name: 'ErrorHandler_timeoutError',
      desc: 'Message shown when a request times out.',
      args: [],
    );
  }

  /// `some thing went wrong, try again later`
  String get ErrorHandler_defaultError {
    return Intl.message(
      'some thing went wrong, try again later',
      name: 'ErrorHandler_defaultError',
      desc: 'Generic error message for fallback scenarios.',
      args: [],
    );
  }

  /// `cache error, try again later`
  String get ErrorHandler_cacheError {
    return Intl.message(
      'cache error, try again later',
      name: 'ErrorHandler_cacheError',
      desc: 'Error message for issues with the cache.',
      args: [],
    );
  }

  /// `Please check your internet connection`
  String get ErrorHandler_noInternetError {
    return Intl.message(
      'Please check your internet connection',
      name: 'ErrorHandler_noInternetError',
      desc: 'Message shown when there is no internet connection.',
      args: [],
    );
  }

  /// `Unsupported, please try Again later`
  String get ErrorHandler_methodNotAllowedError {
    return Intl.message(
      'Unsupported, please try Again later',
      name: 'ErrorHandler_methodNotAllowedError',
      desc: 'Message for unsupported or forbidden HTTP methods.',
      args: [],
    );
  }

  /// `Permanent redirect, method and body will not change`
  String get ErrorHandler_permanentRedirect {
    return Intl.message(
      'Permanent redirect, method and body will not change',
      name: 'ErrorHandler_permanentRedirect',
      desc: 'Message for when the resource has been permanently redirected.',
      args: [],
    );
  }

  /// `Too many requests. Please try again later.`
  String get ErrorHandler_tooManyRequests {
    return Intl.message(
      'Too many requests. Please try again later.',
      name: 'ErrorHandler_tooManyRequests',
      desc: 'Message shown when the server has received too many requests.',
      args: [],
    );
  }

  /// `Access to this resource is denied due to legal reasons.`
  String get ErrorHandler_unavailableForLegalReasons {
    return Intl.message(
      'Access to this resource is denied due to legal reasons.',
      name: 'ErrorHandler_unavailableForLegalReasons',
      desc:
          'Message shown when access to a resource is blocked for legal reasons.',
      args: [],
    );
  }

  /// `Unknown error occurred`
  String get ErrorHandler_unknownErrorOccurred {
    return Intl.message(
      'Unknown error occurred',
      name: 'ErrorHandler_unknownErrorOccurred',
      desc: 'Generic message for any unknown errors.',
      args: [],
    );
  }

  /// `Connection to server failed`
  String get ErrorHandler_connectionError {
    return Intl.message(
      'Connection to server failed',
      name: 'ErrorHandler_connectionError',
      desc: 'Message shown when the connection to the server fails.',
      args: [],
    );
  }

  /// `Request to the server was cancelled`
  String get ErrorHandler_requestError {
    return Intl.message(
      'Request to the server was cancelled',
      name: 'ErrorHandler_requestError',
      desc: 'Message for when the request is cancelled before completion.',
      args: [],
    );
  }

  /// `Connection timeout with the server`
  String get ErrorHandler_connectionTimeout {
    return Intl.message(
      'Connection timeout with the server',
      name: 'ErrorHandler_connectionTimeout',
      desc: 'Error message for when the connection times out.',
      args: [],
    );
  }

  /// `Connection to the server failed due to internet connection`
  String get ErrorHandler_connectionToServerFailed {
    return Intl.message(
      'Connection to the server failed due to internet connection',
      name: 'ErrorHandler_connectionToServerFailed',
      desc: 'Message when the server connection fails due to network issues.',
      args: [],
    );
  }

  /// `Receive timeout in connection with the server`
  String get ErrorHandler_receiveTimeout {
    return Intl.message(
      'Receive timeout in connection with the server',
      name: 'ErrorHandler_receiveTimeout',
      desc: 'Message for when a receive timeout occurs in a server connection.',
      args: [],
    );
  }

  /// `Send timeout in connection with the server`
  String get ErrorHandler_sendTimeout {
    return Intl.message(
      'Send timeout in connection with the server',
      name: 'ErrorHandler_sendTimeout',
      desc: 'Message for when a send timeout occurs in a server connection.',
      args: [],
    );
  }

  /// `Something went wrong`
  String get ErrorHandler_somethingWentWrong {
    return Intl.message(
      'Something went wrong',
      name: 'ErrorHandler_somethingWentWrong',
      desc: 'Generic error message for any unspecified issues.',
      args: [],
    );
  }

  /// `Error Occurred!`
  String get ErrorWidgets_errorOccurred {
    return Intl.message(
      'Error Occurred!',
      name: 'ErrorWidgets_errorOccurred',
      desc: 'Message displayed when an error occurs.',
      args: [],
    );
  }

  /// `Error Summary`
  String get ErrorWidgets_errorSummary {
    return Intl.message(
      'Error Summary',
      name: 'ErrorWidgets_errorSummary',
      desc: 'Label for a section summarizing an error.',
      args: [],
    );
  }

  /// `Error Context`
  String get ErrorWidgets_errorContext {
    return Intl.message(
      'Error Context',
      name: 'ErrorWidgets_errorContext',
      desc: 'Label for a section describing the error\'s context.',
      args: [],
    );
  }

  /// `Exception`
  String get ErrorWidgets_exception {
    return Intl.message(
      'Exception',
      name: 'ErrorWidgets_exception',
      desc: 'Label for an exception that caused the error.',
      args: [],
    );
  }

  /// `Error Code`
  String get ErrorWidgets_errorCode {
    return Intl.message(
      'Error Code',
      name: 'ErrorWidgets_errorCode',
      desc: 'Label for displaying the error code.',
      args: [],
    );
  }

  /// `No Internet Connection`
  String get NoInternetWidget_noInternetConnection {
    return Intl.message(
      'No Internet Connection',
      name: 'NoInternetWidget_noInternetConnection',
      desc: 'Message shown when there is no internet connection.',
      args: [],
    );
  }

  /// `Something wrong with your connection, Please try again after a moment`
  String get NoInternetWidget_checkInternetConnection {
    return Intl.message(
      'Something wrong with your connection, Please try again after a moment',
      name: 'NoInternetWidget_checkInternetConnection',
      desc: 'Message instructing the user to check their internet connection.',
      args: [],
    );
  }

  /// `Error: {errCode}, {err}`
  String GeneralMessages_error(Object errCode, Object err) {
    return Intl.message(
      'Error: $errCode, $err',
      name: 'GeneralMessages_error',
      desc:
          'General error message displaying error code and error description.',
      args: [errCode, err],
    );
  }

  /// `No image available`
  String get GeneralMessages_noImageAvailable {
    return Intl.message(
      'No image available',
      name: 'GeneralMessages_noImageAvailable',
      desc: 'Message shown when an image is unavailable.',
      args: [],
    );
  }

  /// `Error {errCode}`
  String GeneralMessages_stateError(Object errCode) {
    return Intl.message(
      'Error $errCode',
      name: 'GeneralMessages_stateError',
      desc:
          'General error message displaying error code on cubit state errors.',
      args: [errCode],
    );
  }

  /// `Error`
  String get error {
    return Intl.message(
      'Error',
      name: 'error',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get success {
    return Intl.message(
      'Success',
      name: 'success',
      desc: '',
      args: [],
    );
  }

  /// `Karballa`
  String get karballa {
    return Intl.message(
      'Karballa',
      name: 'karballa',
      desc: 'Application name',
      args: [],
    );
  }

  /// `Ready to explore?`
  String get readyToExplore {
    return Intl.message(
      'Ready to explore?',
      name: 'readyToExplore',
      desc: '',
      args: [],
    );
  }

  /// `Registration by phone number`
  String get registrationByPhoneNumber {
    return Intl.message(
      'Registration by phone number',
      name: 'registrationByPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message(
      'Login',
      name: 'login',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message(
      'Password',
      name: 'password',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account? <a>Register as user</a> or <b>Register as real estate company</b> or <c>Continue as guest</c>`
  String get dontHaveAnAccount {
    return Intl.message(
      'Don\'t have an account? <a>Register as user</a> or <b>Register as real estate company</b> or <c>Continue as guest</c>',
      name: 'dontHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Remember Me`
  String get rememberMe {
    return Intl.message(
      'Remember Me',
      name: 'rememberMe',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your phone number`
  String get pleaseEnterYourPhoneNumber {
    return Intl.message(
      'Please enter your phone number',
      name: 'pleaseEnterYourPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid phone number`
  String get pleaseEnterAValidPhoneNumber {
    return Intl.message(
      'Please enter a valid phone number',
      name: 'pleaseEnterAValidPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your password`
  String get pleaseEnterYourPassword {
    return Intl.message(
      'Please enter your password',
      name: 'pleaseEnterYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get passwordMustBeAtLeast8Characters {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'passwordMustBeAtLeast8Characters',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get register {
    return Intl.message(
      'Register',
      name: 'register',
      desc: '',
      args: [],
    );
  }

  /// `First Name`
  String get firstName {
    return Intl.message(
      'First Name',
      name: 'firstName',
      desc: '',
      args: [],
    );
  }

  /// `Last Name`
  String get lastName {
    return Intl.message(
      'Last Name',
      name: 'lastName',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message(
      'Email',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `Password Confirmation`
  String get passwordConfirmation {
    return Intl.message(
      'Password Confirmation',
      name: 'passwordConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account? <a>login</a>`
  String get alreadyHaveAnAccount {
    return Intl.message(
      'Already have an account? <a>login</a>',
      name: 'alreadyHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Phone number already registered`
  String get phoneNumberAlreadyRegistered {
    return Intl.message(
      'Phone number already registered',
      name: 'phoneNumberAlreadyRegistered',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your first name`
  String get pleaseEnterYourFirstName {
    return Intl.message(
      'Please enter your first name',
      name: 'pleaseEnterYourFirstName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your last name`
  String get pleaseEnterYourLastName {
    return Intl.message(
      'Please enter your last name',
      name: 'pleaseEnterYourLastName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email`
  String get pleaseEnterYourEmail {
    return Intl.message(
      'Please enter your email',
      name: 'pleaseEnterYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get pleaseEnterAValidEmail {
    return Intl.message(
      'Please enter a valid email',
      name: 'pleaseEnterAValidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your password`
  String get pleaseConfirmYourPassword {
    return Intl.message(
      'Please confirm your password',
      name: 'pleaseConfirmYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwordsDoNotMatch {
    return Intl.message(
      'Passwords do not match',
      name: 'passwordsDoNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Enter the code`
  String get enterTheCode {
    return Intl.message(
      'Enter the code',
      name: 'enterTheCode',
      desc: '',
      args: [],
    );
  }

  /// `Enter the 4 numbers that were sent to your phone number <a>{phoneNumber}</a>`
  String enterThe4NumbersThatWereSentToYourPhone(Object phoneNumber) {
    return Intl.message(
      'Enter the 4 numbers that were sent to your phone number <a>$phoneNumber</a>',
      name: 'enterThe4NumbersThatWereSentToYourPhone',
      desc: '',
      args: [phoneNumber],
    );
  }

  /// `Enter confirmation code`
  String get enterConfirmationCode {
    return Intl.message(
      'Enter confirmation code',
      name: 'enterConfirmationCode',
      desc: '',
      args: [],
    );
  }

  /// `Didn't receive the verification code? <a>Resend the verification code</a>`
  String get didntReceiveTheVerificationCoderesendTheVerificationCode {
    return Intl.message(
      'Didn\'t receive the verification code? <a>Resend the verification code</a>',
      name: 'didntReceiveTheVerificationCoderesendTheVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the activation code`
  String get pleaseEnterTheActivationCode {
    return Intl.message(
      'Please enter the activation code',
      name: 'pleaseEnterTheActivationCode',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password`
  String get forgot {
    return Intl.message(
      'Forgot Password',
      name: 'forgot',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continueBtn {
    return Intl.message(
      'Continue',
      name: 'continueBtn',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your new password`
  String get pleaseEnterYourNewPassword {
    return Intl.message(
      'Please enter your new password',
      name: 'pleaseEnterYourNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your new password`
  String get pleaseConfirmYourNewPassword {
    return Intl.message(
      'Please confirm your new password',
      name: 'pleaseConfirmYourNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Passwords does not match`
  String get passwordsDoesNotMatch {
    return Intl.message(
      'Passwords does not match',
      name: 'passwordsDoesNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Hello\n<a>{userName}</a>`
  String hello(Object userName) {
    return Intl.message(
      'Hello\n<a>$userName</a>',
      name: 'hello',
      desc: '',
      args: [userName],
    );
  }

  /// `Find a Home, Apartment`
  String get findAHomeApartment {
    return Intl.message(
      'Find a Home, Apartment',
      name: 'findAHomeApartment',
      desc: '',
      args: [],
    );
  }

  /// `Add an ad`
  String get addAnAd {
    return Intl.message(
      'Add an ad',
      name: 'addAnAd',
      desc: '',
      args: [],
    );
  }

  /// `{price} <a>/Month</a>`
  String pricePerMonth(Object price) {
    return Intl.message(
      '$price <a>/Month</a>',
      name: 'pricePerMonth',
      desc: '',
      args: [price],
    );
  }

  /// `Sell`
  String get sell {
    return Intl.message(
      'Sell',
      name: 'sell',
      desc: '',
      args: [],
    );
  }

  /// `Rent`
  String get rent {
    return Intl.message(
      'Rent',
      name: 'rent',
      desc: '',
      args: [],
    );
  }

  /// `Per Month`
  String get perMonth {
    return Intl.message(
      'Per Month',
      name: 'perMonth',
      desc: '',
      args: [],
    );
  }

  /// `Location and Utilities`
  String get locationAndUtilities {
    return Intl.message(
      'Location and Utilities',
      name: 'locationAndUtilities',
      desc: '',
      args: [],
    );
  }

  /// `Evaluations`
  String get evaluations {
    return Intl.message(
      'Evaluations',
      name: 'evaluations',
      desc: '',
      args: [],
    );
  }

  /// `View all`
  String get viewAll {
    return Intl.message(
      'View all',
      name: 'viewAll',
      desc: '',
      args: [],
    );
  }

  /// `{ratingCount} Rating`
  String rating(Object ratingCount) {
    return Intl.message(
      '$ratingCount Rating',
      name: 'rating',
      desc: '',
      args: [ratingCount],
    );
  }

  /// `{location} away from your location`
  String awayFromYourLocation(Object location) {
    return Intl.message(
      '$location away from your location',
      name: 'awayFromYourLocation',
      desc: '',
      args: [location],
    );
  }

  /// `Call Now`
  String get callNow {
    return Intl.message(
      'Call Now',
      name: 'callNow',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to close the app?`
  String get areYouSureYouWantToCloseTheApp {
    return Intl.message(
      'Are you sure you want to close the app?',
      name: 'areYouSureYouWantToCloseTheApp',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get yes {
    return Intl.message(
      'Yes',
      name: 'yes',
      desc: '',
      args: [],
    );
  }

  /// `No`
  String get no {
    return Intl.message(
      'No',
      name: 'no',
      desc: '',
      args: [],
    );
  }

  /// `Bookmarks`
  String get bookmarks {
    return Intl.message(
      'Bookmarks',
      name: 'bookmarks',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message(
      'Settings',
      name: 'settings',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get language {
    return Intl.message(
      'Language',
      name: 'language',
      desc: '',
      args: [],
    );
  }

  /// `Delete Account`
  String get deleteAccount {
    return Intl.message(
      'Delete Account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account?`
  String get areYouSureYouWantToDeleteYourAccount {
    return Intl.message(
      'Are you sure you want to delete your account?',
      name: 'areYouSureYouWantToDeleteYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message(
      'Logout',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `My Ads`
  String get myAds {
    return Intl.message(
      'My Ads',
      name: 'myAds',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message(
      'Confirm',
      name: 'confirm',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message(
      'Next',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `Your property has been successfully added`
  String get yourPropertyHasBeenSuccessfullyAdded {
    return Intl.message(
      'Your property has been successfully added',
      name: 'yourPropertyHasBeenSuccessfullyAdded',
      desc: '',
      args: [],
    );
  }

  /// `Finish`
  String get finish {
    return Intl.message(
      'Finish',
      name: 'finish',
      desc: '',
      args: [],
    );
  }

  /// `Add more`
  String get addMore {
    return Intl.message(
      'Add more',
      name: 'addMore',
      desc: '',
      args: [],
    );
  }

  /// `Hello, Fill in the details of your <a>property</a>`
  String get helloFillInTheDetailsOfYourProperty {
    return Intl.message(
      'Hello, Fill in the details of your <a>property</a>',
      name: 'helloFillInTheDetailsOfYourProperty',
      desc: '',
      args: [],
    );
  }

  /// `Property Description`
  String get propertyDescription {
    return Intl.message(
      'Property Description',
      name: 'propertyDescription',
      desc: '',
      args: [],
    );
  }

  /// `Property Type`
  String get propertyType {
    return Intl.message(
      'Property Type',
      name: 'propertyType',
      desc: '',
      args: [],
    );
  }

  /// `Where is the <a>location</a>?`
  String get whereIsTheLocation {
    return Intl.message(
      'Where is the <a>location</a>?',
      name: 'whereIsTheLocation',
      desc: '',
      args: [],
    );
  }

  /// `Add <a>photos</a> of your property`
  String get addPhotosOfYourProperty {
    return Intl.message(
      'Add <a>photos</a> of your property',
      name: 'addPhotosOfYourProperty',
      desc: '',
      args: [],
    );
  }

  /// `Almost done. Continue filling out the information`
  String get almostDoneContinueFillingOutTheInformation {
    return Intl.message(
      'Almost done. Continue filling out the information',
      name: 'almostDoneContinueFillingOutTheInformation',
      desc: '',
      args: [],
    );
  }

  /// `Rental price`
  String get rentalPrice {
    return Intl.message(
      'Rental price',
      name: 'rentalPrice',
      desc: '',
      args: [],
    );
  }

  /// `Property Details`
  String get propertyDetails {
    return Intl.message(
      'Property Details',
      name: 'propertyDetails',
      desc: '',
      args: [],
    );
  }

  /// `Environment/Facilities`
  String get environmentFacilities {
    return Intl.message(
      'Environment/Facilities',
      name: 'environmentFacilities',
      desc: '',
      args: [],
    );
  }

  /// `Personal Account`
  String get personalAccount {
    return Intl.message(
      'Personal Account',
      name: 'personalAccount',
      desc: '',
      args: [],
    );
  }

  /// `Put your property for rent in Karballa Real Estate!`
  String get putYourPropertyForRentInKarballaRealEstate {
    return Intl.message(
      'Put your property for rent in Karballa Real Estate!',
      name: 'putYourPropertyForRentInKarballaRealEstate',
      desc: '',
      args: [],
    );
  }

  /// `Legal Divisions`
  String get legalDivisions {
    return Intl.message(
      'Legal Divisions',
      name: 'legalDivisions',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message(
      'Search',
      name: 'search',
      desc: '',
      args: [],
    );
  }

  /// `Breif`
  String get breif {
    return Intl.message(
      'Breif',
      name: 'breif',
      desc: '',
      args: [],
    );
  }

  /// `Ratings`
  String get ratings {
    return Intl.message(
      'Ratings',
      name: 'ratings',
      desc: '',
      args: [],
    );
  }

  /// `Social Media Links`
  String get socialMediaLinks {
    return Intl.message(
      'Social Media Links',
      name: 'socialMediaLinks',
      desc: '',
      args: [],
    );
  }

  /// `Facebook`
  String get facebook {
    return Intl.message(
      'Facebook',
      name: 'facebook',
      desc: '',
      args: [],
    );
  }

  /// `Twitter`
  String get twitter {
    return Intl.message(
      'Twitter',
      name: 'twitter',
      desc: '',
      args: [],
    );
  }

  /// `YouTube`
  String get youtube {
    return Intl.message(
      'YouTube',
      name: 'youtube',
      desc: '',
      args: [],
    );
  }

  /// `Instagram`
  String get instagram {
    return Intl.message(
      'Instagram',
      name: 'instagram',
      desc: '',
      args: [],
    );
  }

  /// `Snapchat`
  String get snapchat {
    return Intl.message(
      'Snapchat',
      name: 'snapchat',
      desc: '',
      args: [],
    );
  }

  /// `TikTok`
  String get tiktok {
    return Intl.message(
      'TikTok',
      name: 'tiktok',
      desc: '',
      args: [],
    );
  }

  /// `Pinterest`
  String get pinterest {
    return Intl.message(
      'Pinterest',
      name: 'pinterest',
      desc: '',
      args: [],
    );
  }

  /// `About Us`
  String get aboutUs {
    return Intl.message(
      'About Us',
      name: 'aboutUs',
      desc: '',
      args: [],
    );
  }

  /// `Real state offices`
  String get realStateOffices {
    return Intl.message(
      'Real state offices',
      name: 'realStateOffices',
      desc: '',
      args: [],
    );
  }

  /// `Best Construction Companies`
  String get bestConstructionCompanies {
    return Intl.message(
      'Best Construction Companies',
      name: 'bestConstructionCompanies',
      desc: '',
      args: [],
    );
  }

  /// `Real Estates`
  String get realEstates {
    return Intl.message(
      'Real Estates',
      name: 'realEstates',
      desc: '',
      args: [],
    );
  }

  /// `Update Ad`
  String get updateAd {
    return Intl.message(
      'Update Ad',
      name: 'updateAd',
      desc: '',
      args: [],
    );
  }

  /// `Change Status`
  String get changeStatus {
    return Intl.message(
      'Change Status',
      name: 'changeStatus',
      desc: '',
      args: [],
    );
  }

  /// `Delete Ad`
  String get deleteAd {
    return Intl.message(
      'Delete Ad',
      name: 'deleteAd',
      desc: '',
      args: [],
    );
  }

  /// `Add your review`
  String get addYourReview {
    return Intl.message(
      'Add your review',
      name: 'addYourReview',
      desc: '',
      args: [],
    );
  }

  /// `Submit Review`
  String get submitReview {
    return Intl.message(
      'Submit Review',
      name: 'submitReview',
      desc: '',
      args: [],
    );
  }

  /// `Electricity`
  String get electricity {
    return Intl.message(
      'Electricity',
      name: 'electricity',
      desc: '',
      args: [],
    );
  }

  /// `Water Supply`
  String get waterSupply {
    return Intl.message(
      'Water Supply',
      name: 'waterSupply',
      desc: '',
      args: [],
    );
  }

  /// `Gas Supply`
  String get gasSupply {
    return Intl.message(
      'Gas Supply',
      name: 'gasSupply',
      desc: '',
      args: [],
    );
  }

  /// `Sewage System`
  String get sewageSystem {
    return Intl.message(
      'Sewage System',
      name: 'sewageSystem',
      desc: '',
      args: [],
    );
  }

  /// `Internet/Wi-Fi`
  String get internetWiFi {
    return Intl.message(
      'Internet/Wi-Fi',
      name: 'internetWiFi',
      desc: '',
      args: [],
    );
  }

  /// `Cable TV`
  String get cableTV {
    return Intl.message(
      'Cable TV',
      name: 'cableTV',
      desc: '',
      args: [],
    );
  }

  /// `Solar Power`
  String get solarPower {
    return Intl.message(
      'Solar Power',
      name: 'solarPower',
      desc: '',
      args: [],
    );
  }

  /// `Trash Collection`
  String get trashCollection {
    return Intl.message(
      'Trash Collection',
      name: 'trashCollection',
      desc: '',
      args: [],
    );
  }

  /// `Recycling Services`
  String get recyclingServices {
    return Intl.message(
      'Recycling Services',
      name: 'recyclingServices',
      desc: '',
      args: [],
    );
  }

  /// `Heating`
  String get heating {
    return Intl.message(
      'Heating',
      name: 'heating',
      desc: '',
      args: [],
    );
  }

  /// `Air Conditioning`
  String get airConditioning {
    return Intl.message(
      'Air Conditioning',
      name: 'airConditioning',
      desc: '',
      args: [],
    );
  }

  /// `Smart Home Features`
  String get smartHomeFeatures {
    return Intl.message(
      'Smart Home Features',
      name: 'smartHomeFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Fully Furnished`
  String get fullyFurnished {
    return Intl.message(
      'Fully Furnished',
      name: 'fullyFurnished',
      desc: '',
      args: [],
    );
  }

  /// `Modern Kitchen`
  String get modernKitchen {
    return Intl.message(
      'Modern Kitchen',
      name: 'modernKitchen',
      desc: '',
      args: [],
    );
  }

  /// `Walk-in Closet`
  String get walkInCloset {
    return Intl.message(
      'Walk-in Closet',
      name: 'walkInCloset',
      desc: '',
      args: [],
    );
  }

  /// `Laundry Room`
  String get laundryRoom {
    return Intl.message(
      'Laundry Room',
      name: 'laundryRoom',
      desc: '',
      args: [],
    );
  }

  /// `Home Office`
  String get homeOffice {
    return Intl.message(
      'Home Office',
      name: 'homeOffice',
      desc: '',
      args: [],
    );
  }

  /// `Fireplace`
  String get fireplace {
    return Intl.message(
      'Fireplace',
      name: 'fireplace',
      desc: '',
      args: [],
    );
  }

  /// `Elevator`
  String get elevator {
    return Intl.message(
      'Elevator',
      name: 'elevator',
      desc: '',
      args: [],
    );
  }

  /// `Gym/Fitness Center`
  String get gymFitnessCenter {
    return Intl.message(
      'Gym/Fitness Center',
      name: 'gymFitnessCenter',
      desc: '',
      args: [],
    );
  }

  /// `Sauna/Steam Room`
  String get saunaSteamRoom {
    return Intl.message(
      'Sauna/Steam Room',
      name: 'saunaSteamRoom',
      desc: '',
      args: [],
    );
  }

  /// `Indoor Pool`
  String get indoorPool {
    return Intl.message(
      'Indoor Pool',
      name: 'indoorPool',
      desc: '',
      args: [],
    );
  }

  /// `Home Theater`
  String get homeTheater {
    return Intl.message(
      'Home Theater',
      name: 'homeTheater',
      desc: '',
      args: [],
    );
  }

  /// `Security System`
  String get securitySystem {
    return Intl.message(
      'Security System',
      name: 'securitySystem',
      desc: '',
      args: [],
    );
  }

  /// `Pet-Friendly Features`
  String get petFriendlyFeatures {
    return Intl.message(
      'Pet-Friendly Features',
      name: 'petFriendlyFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Balcony/Terrace`
  String get balconyTerrace {
    return Intl.message(
      'Balcony/Terrace',
      name: 'balconyTerrace',
      desc: '',
      args: [],
    );
  }

  /// `Garden/Yard`
  String get gardenYard {
    return Intl.message(
      'Garden/Yard',
      name: 'gardenYard',
      desc: '',
      args: [],
    );
  }

  /// `Swimming Pool`
  String get swimmingPool {
    return Intl.message(
      'Swimming Pool',
      name: 'swimmingPool',
      desc: '',
      args: [],
    );
  }

  /// `Parking (Garage, Driveway, Covered Parking)`
  String get parking {
    return Intl.message(
      'Parking (Garage, Driveway, Covered Parking)',
      name: 'parking',
      desc: '',
      args: [],
    );
  }

  /// `Playground`
  String get playground {
    return Intl.message(
      'Playground',
      name: 'playground',
      desc: '',
      args: [],
    );
  }

  /// `BBQ Area`
  String get bbqArea {
    return Intl.message(
      'BBQ Area',
      name: 'bbqArea',
      desc: '',
      args: [],
    );
  }

  /// `Outdoor Seating`
  String get outdoorSeating {
    return Intl.message(
      'Outdoor Seating',
      name: 'outdoorSeating',
      desc: '',
      args: [],
    );
  }

  /// `Private Beach Access`
  String get privateBeachAccess {
    return Intl.message(
      'Private Beach Access',
      name: 'privateBeachAccess',
      desc: '',
      args: [],
    );
  }

  /// `Rooftop Deck`
  String get rooftopDeck {
    return Intl.message(
      'Rooftop Deck',
      name: 'rooftopDeck',
      desc: '',
      args: [],
    );
  }

  /// `Fenced Yard`
  String get fencedYard {
    return Intl.message(
      'Fenced Yard',
      name: 'fencedYard',
      desc: '',
      args: [],
    );
  }

  /// `24/7 Security`
  String get security24_7 {
    return Intl.message(
      '24/7 Security',
      name: 'security24_7',
      desc: '',
      args: [],
    );
  }

  /// `Gated Community`
  String get gatedCommunity {
    return Intl.message(
      'Gated Community',
      name: 'gatedCommunity',
      desc: '',
      args: [],
    );
  }

  /// `Clubhouse`
  String get clubhouse {
    return Intl.message(
      'Clubhouse',
      name: 'clubhouse',
      desc: '',
      args: [],
    );
  }

  /// `Shared Gym`
  String get sharedGym {
    return Intl.message(
      'Shared Gym',
      name: 'sharedGym',
      desc: '',
      args: [],
    );
  }

  /// `Shared Pool`
  String get sharedPool {
    return Intl.message(
      'Shared Pool',
      name: 'sharedPool',
      desc: '',
      args: [],
    );
  }

  /// `Tennis/Basketball Court`
  String get tennisBasketballCourt {
    return Intl.message(
      'Tennis/Basketball Court',
      name: 'tennisBasketballCourt',
      desc: '',
      args: [],
    );
  }

  /// `Walking/Jogging Trails`
  String get walkingJoggingTrails {
    return Intl.message(
      'Walking/Jogging Trails',
      name: 'walkingJoggingTrails',
      desc: '',
      args: [],
    );
  }

  /// `Dog Park`
  String get dogPark {
    return Intl.message(
      'Dog Park',
      name: 'dogPark',
      desc: '',
      args: [],
    );
  }

  /// `Concierge Service`
  String get conciergeService {
    return Intl.message(
      'Concierge Service',
      name: 'conciergeService',
      desc: '',
      args: [],
    );
  }

  /// `Community Garden`
  String get communityGarden {
    return Intl.message(
      'Community Garden',
      name: 'communityGarden',
      desc: '',
      args: [],
    );
  }

  /// `Event Spaces`
  String get eventSpaces {
    return Intl.message(
      'Event Spaces',
      name: 'eventSpaces',
      desc: '',
      args: [],
    );
  }

  /// `Bike Storage`
  String get bikeStorage {
    return Intl.message(
      'Bike Storage',
      name: 'bikeStorage',
      desc: '',
      args: [],
    );
  }

  /// `Car Charging Stations (EV Charging)`
  String get carChargingStations {
    return Intl.message(
      'Car Charging Stations (EV Charging)',
      name: 'carChargingStations',
      desc: '',
      args: [],
    );
  }

  /// `High-Speed Internet`
  String get highSpeedInternet {
    return Intl.message(
      'High-Speed Internet',
      name: 'highSpeedInternet',
      desc: '',
      args: [],
    );
  }

  /// `Conference Rooms`
  String get conferenceRooms {
    return Intl.message(
      'Conference Rooms',
      name: 'conferenceRooms',
      desc: '',
      args: [],
    );
  }

  /// `Reception Area`
  String get receptionArea {
    return Intl.message(
      'Reception Area',
      name: 'receptionArea',
      desc: '',
      args: [],
    );
  }

  /// `Cafeteria`
  String get cafeteria {
    return Intl.message(
      'Cafeteria',
      name: 'cafeteria',
      desc: '',
      args: [],
    );
  }

  /// `Parking Lot`
  String get parkingLot {
    return Intl.message(
      'Parking Lot',
      name: 'parkingLot',
      desc: '',
      args: [],
    );
  }

  /// `Security Services`
  String get securityServices {
    return Intl.message(
      'Security Services',
      name: 'securityServices',
      desc: '',
      args: [],
    );
  }

  /// `Restrooms`
  String get restrooms {
    return Intl.message(
      'Restrooms',
      name: 'restrooms',
      desc: '',
      args: [],
    );
  }

  /// `Storage Space`
  String get storageSpace {
    return Intl.message(
      'Storage Space',
      name: 'storageSpace',
      desc: '',
      args: [],
    );
  }

  /// `Wheelchair Accessibility`
  String get wheelchairAccessibility {
    return Intl.message(
      'Wheelchair Accessibility',
      name: 'wheelchairAccessibility',
      desc: '',
      args: [],
    );
  }

  /// `Energy-Efficient Appliances`
  String get energyEfficientAppliances {
    return Intl.message(
      'Energy-Efficient Appliances',
      name: 'energyEfficientAppliances',
      desc: '',
      args: [],
    );
  }

  /// `Water-Efficient Fixtures`
  String get waterEfficientFixtures {
    return Intl.message(
      'Water-Efficient Fixtures',
      name: 'waterEfficientFixtures',
      desc: '',
      args: [],
    );
  }

  /// `Green Building Certification (LEED, ENERGY STAR)`
  String get greenBuildingCertification {
    return Intl.message(
      'Green Building Certification (LEED, ENERGY STAR)',
      name: 'greenBuildingCertification',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Public Transport`
  String get proximityToPublicTransport {
    return Intl.message(
      'Proximity to Public Transport',
      name: 'proximityToPublicTransport',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Schools`
  String get proximityToSchools {
    return Intl.message(
      'Proximity to Schools',
      name: 'proximityToSchools',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Shopping Centers`
  String get proximityToShoppingCenters {
    return Intl.message(
      'Proximity to Shopping Centers',
      name: 'proximityToShoppingCenters',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Hospitals`
  String get proximityToHospitals {
    return Intl.message(
      'Proximity to Hospitals',
      name: 'proximityToHospitals',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Parks`
  String get proximityToParks {
    return Intl.message(
      'Proximity to Parks',
      name: 'proximityToParks',
      desc: '',
      args: [],
    );
  }

  /// `Noise Reduction Features`
  String get noiseReductionFeatures {
    return Intl.message(
      'Noise Reduction Features',
      name: 'noiseReductionFeatures',
      desc: '',
      args: [],
    );
  }

  /// `No Reviews`
  String get noReviews {
    return Intl.message(
      'No Reviews',
      name: 'noReviews',
      desc: '',
      args: [],
    );
  }

  /// `Be the first to review this property`
  String get beTheFirstToReviewThisProperty {
    return Intl.message(
      'Be the first to review this property',
      name: 'beTheFirstToReviewThisProperty',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message(
      'Categories',
      name: 'categories',
      desc: '',
      args: [],
    );
  }

  /// `Construction Companies`
  String get constructionCompanies {
    return Intl.message(
      'Construction Companies',
      name: 'constructionCompanies',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Offices`
  String get realEstateOffices {
    return Intl.message(
      'Real Estate Offices',
      name: 'realEstateOffices',
      desc: '',
      args: [],
    );
  }

  /// `Pin is incorrect`
  String get pinIsIncorrect {
    return Intl.message(
      'Pin is incorrect',
      name: 'pinIsIncorrect',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message(
      'Skip',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `Bedroom`
  String get bedroom {
    return Intl.message(
      'Bedroom',
      name: 'bedroom',
      desc: '',
      args: [],
    );
  }

  /// `Bathroom`
  String get bathroom {
    return Intl.message(
      'Bathroom',
      name: 'bathroom',
      desc: '',
      args: [],
    );
  }

  /// `Kitchen`
  String get kitchen {
    return Intl.message(
      'Kitchen',
      name: 'kitchen',
      desc: '',
      args: [],
    );
  }

  /// `Living Room`
  String get livingRoom {
    return Intl.message(
      'Living Room',
      name: 'livingRoom',
      desc: '',
      args: [],
    );
  }

  /// `Balcony`
  String get balcony {
    return Intl.message(
      'Balcony',
      name: 'balcony',
      desc: '',
      args: [],
    );
  }

  /// `Find the best option for your <a>future home</a>`
  String get findTheBestOptionForYourFutureHome {
    return Intl.message(
      'Find the best option for your <a>future home</a>',
      name: 'findTheBestOptionForYourFutureHome',
      desc: '',
      args: [],
    );
  }

  /// `Find the best place to stay at a <a>good price</a>`
  String get findTheBestPlaceToStayAtAGoodPrice {
    return Intl.message(
      'Find the best place to stay at a <a>good price</a>',
      name: 'findTheBestPlaceToStayAtAGoodPrice',
      desc: '',
      args: [],
    );
  }

  /// `Rent out your property quickly <a>with one click</a>`
  String get rentOutYourPropertyQuicklyWithOneClick {
    return Intl.message(
      'Rent out your property quickly <a>with one click</a>',
      name: 'rentOutYourPropertyQuicklyWithOneClick',
      desc: '',
      args: [],
    );
  }

  /// `Featured ads`
  String get featuredAds {
    return Intl.message(
      'Featured ads',
      name: 'featuredAds',
      desc: '',
      args: [],
    );
  }

  /// `Contact us`
  String get contactUs {
    return Intl.message(
      'Contact us',
      name: 'contactUs',
      desc: '',
      args: [],
    );
  }

  /// `Others`
  String get others {
    return Intl.message(
      'Others',
      name: 'others',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message(
      'Address',
      name: 'address',
      desc: '',
      args: [],
    );
  }

  /// `Whatsapp`
  String get whatsapp {
    return Intl.message(
      'Whatsapp',
      name: 'whatsapp',
      desc: '',
      args: [],
    );
  }

  /// `Search now`
  String get searchNow {
    return Intl.message(
      'Search now',
      name: 'searchNow',
      desc: '',
      args: [],
    );
  }

  /// `Select the type of ad you want to add`
  String get selectTheTypeOfAdYouWantToAdd {
    return Intl.message(
      'Select the type of ad you want to add',
      name: 'selectTheTypeOfAdYouWantToAdd',
      desc: '',
      args: [],
    );
  }

  /// `Normal Ad`
  String get normalAd {
    return Intl.message(
      'Normal Ad',
      name: 'normalAd',
      desc: '',
      args: [],
    );
  }

  /// `Featured Ad`
  String get featuredAd {
    return Intl.message(
      'Featured Ad',
      name: 'featuredAd',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Company name`
  String get officeName {
    return Intl.message(
      'Real Estate Company name',
      name: 'officeName',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Company address`
  String get officeAddress {
    return Intl.message(
      'Real Estate Company address',
      name: 'officeAddress',
      desc: '',
      args: [],
    );
  }

  /// `User`
  String get registerAsUser {
    return Intl.message(
      'User',
      name: 'registerAsUser',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Company`
  String get registerAsOffice {
    return Intl.message(
      'Real Estate Company',
      name: 'registerAsOffice',
      desc: '',
      args: [],
    );
  }

  /// `Call now on Whatsapp`
  String get callNowOnWhatsapp {
    return Intl.message(
      'Call now on Whatsapp',
      name: 'callNowOnWhatsapp',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get price {
    return Intl.message(
      'Price',
      name: 'price',
      desc: '',
      args: [],
    );
  }

  /// `No units found`
  String get noUnitsFound {
    return Intl.message(
      'No units found',
      name: 'noUnitsFound',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =0 {just now} =1 {1 second ago} other {{count} seconds ago}}`
  String timeAgo(num count) {
    return Intl.plural(
      count,
      zero: 'just now',
      one: '1 second ago',
      other: '$count seconds ago',
      name: 'timeAgo',
      desc: 'Time ago messages with pluralization',
      args: [count],
    );
  }

  /// `{count, plural, =1 {1 minute ago} other {{count} minutes ago}}`
  String timeAgoMinute(num count) {
    return Intl.plural(
      count,
      one: '1 minute ago',
      other: '$count minutes ago',
      name: 'timeAgoMinute',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1 {1 hour ago} other {{count} hours ago}}`
  String timeAgoHour(num count) {
    return Intl.plural(
      count,
      one: '1 hour ago',
      other: '$count hours ago',
      name: 'timeAgoHour',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1 {1 day ago} other {{count} days ago}}`
  String timeAgoDay(num count) {
    return Intl.plural(
      count,
      one: '1 day ago',
      other: '$count days ago',
      name: 'timeAgoDay',
      desc: '',
      args: [count],
    );
  }

  /// `Your password changing request was sent to the admins, they will contact you soon`
  String get changePassRequestSuccess {
    return Intl.message(
      'Your password changing request was sent to the admins, they will contact you soon',
      name: 'changePassRequestSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Property description must be added`
  String get propertyDescriptionMustBeAdded {
    return Intl.message(
      'Property description must be added',
      name: 'propertyDescriptionMustBeAdded',
      desc: '',
      args: [],
    );
  }

  /// `Price must be added`
  String get priceMustBeAdded {
    return Intl.message(
      'Price must be added',
      name: 'priceMustBeAdded',
      desc: '',
      args: [],
    );
  }

  /// `Selected Location`
  String get selectedLocation {
    return Intl.message(
      'Selected Location',
      name: 'selectedLocation',
      desc: '',
      args: [],
    );
  }

  /// `Location permission is denied.`
  String get locationPermissionIsDenied {
    return Intl.message(
      'Location permission is denied.',
      name: 'locationPermissionIsDenied',
      desc: '',
      args: [],
    );
  }

  /// `Location service is disabled.`
  String get locationServiceIsDisabled {
    return Intl.message(
      'Location service is disabled.',
      name: 'locationServiceIsDisabled',
      desc: '',
      args: [],
    );
  }

  /// `Property Images`
  String get propertyImages {
    return Intl.message(
      'Property Images',
      name: 'propertyImages',
      desc: '',
      args: [],
    );
  }

  /// `Property Images Must Be Added`
  String get propertyImagesMustBeAdded {
    return Intl.message(
      'Property Images Must Be Added',
      name: 'propertyImagesMustBeAdded',
      desc: '',
      args: [],
    );
  }

  /// `Call`
  String get call {
    return Intl.message(
      'Call',
      name: 'call',
      desc: '',
      args: [],
    );
  }

  /// `Engineering Offices`
  String get engineeringOffices {
    return Intl.message(
      'Engineering Offices',
      name: 'engineeringOffices',
      desc: '',
      args: [],
    );
  }

  /// `Continue as a guest`
  String get continueAsAGuest {
    return Intl.message(
      'Continue as a guest',
      name: 'continueAsAGuest',
      desc: '',
      args: [],
    );
  }

  /// `Select area`
  String get selectArea {
    return Intl.message(
      'Select area',
      name: 'selectArea',
      desc: '',
      args: [],
    );
  }

  /// `Create Ad Form (Individuals)`
  String get createAdFormIndividuals {
    return Intl.message(
      'Create Ad Form (Individuals)',
      name: 'createAdFormIndividuals',
      desc: '',
      args: [],
    );
  }

  /// `Terms of addition`
  String get termsOfAddition {
    return Intl.message(
      'Terms of addition',
      name: 'termsOfAddition',
      desc: '',
      args: [],
    );
  }

  /// `Why do you want to delete this ad?`
  String get whyDoYouWantToDeleteThisAd {
    return Intl.message(
      'Why do you want to delete this ad?',
      name: 'whyDoYouWantToDeleteThisAd',
      desc: '',
      args: [],
    );
  }

  /// `Sold`
  String get sold {
    return Intl.message(
      'Sold',
      name: 'sold',
      desc: '',
      args: [],
    );
  }

  /// `Changed my mind`
  String get changedMyMind {
    return Intl.message(
      'Changed my mind',
      name: 'changedMyMind',
      desc: '',
      args: [],
    );
  }

  /// `Include property-related images only (optional field)`
  String get includePropertyImagesOnly {
    return Intl.message(
      'Include property-related images only (optional field)',
      name: 'includePropertyImagesOnly',
      desc: '',
      args: [],
    );
  }

  /// `Enter the price in the correct format (optional field)`
  String get enterPriceCorrectly {
    return Intl.message(
      'Enter the price in the correct format (optional field)',
      name: 'enterPriceCorrectly',
      desc: '',
      args: [],
    );
  }

  /// `Enter the area, purpose, type, and details`
  String get enterBasicDetails {
    return Intl.message(
      'Enter the area, purpose, type, and details',
      name: 'enterBasicDetails',
      desc: '',
      args: [],
    );
  }

  /// `Select the area, purpose, type, and category accurately`
  String get selectDetailsAccurately {
    return Intl.message(
      'Select the area, purpose, type, and category accurately',
      name: 'selectDetailsAccurately',
      desc: '',
      args: [],
    );
  }

  /// `Mention details such as the area/size`
  String get mentionAreaSize {
    return Intl.message(
      'Mention details such as the area/size',
      name: 'mentionAreaSize',
      desc: '',
      args: [],
    );
  }

  /// `Please write in simple and clear Arabic language`
  String get writeInSimpleArabic {
    return Intl.message(
      'Please write in simple and clear Arabic language',
      name: 'writeInSimpleArabic',
      desc: '',
      args: [],
    );
  }

  /// `Scroll for more`
  String get scrollForMore {
    return Intl.message(
      'Scroll for more',
      name: 'scrollForMore',
      desc: '',
      args: [],
    );
  }

  /// `IQD`
  String get iqd {
    return Intl.message(
      'IQD',
      name: 'iqd',
      desc: '',
      args: [],
    );
  }

  /// `check out this ad https://karblarealestate.com/product/{productId}`
  String shareLink(Object productId) {
    return Intl.message(
      'check out this ad https://karblarealestate.com/product/$productId',
      name: 'shareLink',
      desc: '',
      args: [productId],
    );
  }

  /// `Check out this ad`
  String get checkOutThisAd {
    return Intl.message(
      'Check out this ad',
      name: 'checkOutThisAd',
      desc: '',
      args: [],
    );
  }

  /// `Saled`
  String get saled {
    return Intl.message(
      'Saled',
      name: 'saled',
      desc: '',
      args: [],
    );
  }

  /// `Add Image(s)`
  String get addImages {
    return Intl.message(
      'Add Image(s)',
      name: 'addImages',
      desc: '',
      args: [],
    );
  }

  /// `Whatsapp Chat`
  String get whatsappChat {
    return Intl.message(
      'Whatsapp Chat',
      name: 'whatsappChat',
      desc: '',
      args: [],
    );
  }

  /// `Month`
  String get month {
    return Intl.message(
      'Month',
      name: 'month',
      desc: '',
      args: [],
    );
  }

  /// `Featured`
  String get featured {
    return Intl.message(
      'Featured',
      name: 'featured',
      desc: '',
      args: [],
    );
  }

  /// `Hello, I'm interested in your property *{description}* listed at *{price} IQD*. Could you please provide more details? \nhttps://karblarealestate.com/product/{id}`
  String whatsappMessage(Object description, Object price, Object id) {
    return Intl.message(
      'Hello, I\'m interested in your property *$description* listed at *$price IQD*. Could you please provide more details? \nhttps://karblarealestate.com/product/$id',
      name: 'whatsappMessage',
      desc: '',
      args: [description, price, id],
    );
  }

  /// `Pending`
  String get pending {
    return Intl.message(
      'Pending',
      name: 'pending',
      desc: '',
      args: [],
    );
  }

  /// `Approved`
  String get approved {
    return Intl.message(
      'Approved',
      name: 'approved',
      desc: '',
      args: [],
    );
  }

  /// `Rejected`
  String get rejected {
    return Intl.message(
      'Rejected',
      name: 'rejected',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `You have no notifications yet`
  String get youHaveNoNotificationsYet {
    return Intl.message(
      'You have no notifications yet',
      name: 'youHaveNoNotificationsYet',
      desc: '',
      args: [],
    );
  }

  /// `Region`
  String get region {
    return Intl.message(
      'Region',
      name: 'region',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message(
      'Home',
      name: 'home',
      desc: '',
      args: [],
    );
  }

  /// `New Version Update`
  String get newVersionUpdate {
    return Intl.message(
      'New Version Update',
      name: 'newVersionUpdate',
      desc: '',
      args: [],
    );
  }

  /// `update`
  String get update {
    return Intl.message(
      'update',
      name: 'update',
      desc: '',
      args: [],
    );
  }

  /// `Update your app to the latest version to continue using it.`
  String get updateYourAppToTheLatestVersionToContinueUsing {
    return Intl.message(
      'Update your app to the latest version to continue using it.',
      name: 'updateYourAppToTheLatestVersionToContinueUsing',
      desc: '',
      args: [],
    );
  }

  /// `Residential Complexes`
  String get residentialComplexes {
    return Intl.message(
      'Residential Complexes',
      name: 'residentialComplexes',
      desc: '',
      args: [],
    );
  }

  /// `Add Video`
  String get addVideo {
    return Intl.message(
      'Add Video',
      name: 'addVideo',
      desc: '',
      args: [],
    );
  }

  /// `Required Fields Missing`
  String get requiredFieldsMissing {
    return Intl.message(
      'Required Fields Missing',
      name: 'requiredFieldsMissing',
      desc: '',
      args: [],
    );
  }

  /// `Please fill the following required fields`
  String get pleaseFillAllRequiredFields {
    return Intl.message(
      'Please fill the following required fields',
      name: 'pleaseFillAllRequiredFields',
      desc: '',
      args: [],
    );
  }

  /// `Please enter`
  String get pleaseEnter {
    return Intl.message(
      'Please enter',
      name: 'pleaseEnter',
      desc: '',
      args: [],
    );
  }

  /// `Price must be greater than zero`
  String get priceMustBeGreaterThanZero {
    return Intl.message(
      'Price must be greater than zero',
      name: 'priceMustBeGreaterThanZero',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid price`
  String get pleaseEnterValidPrice {
    return Intl.message(
      'Please enter a valid price',
      name: 'pleaseEnterValidPrice',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Price`
  String get invalidPrice {
    return Intl.message(
      'Invalid Price',
      name: 'invalidPrice',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid phone number`
  String get pleaseEnterValidPhoneNumber {
    return Intl.message(
      'Please enter a valid phone number',
      name: 'pleaseEnterValidPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Phone Number`
  String get invalidPhoneNumber {
    return Intl.message(
      'Invalid Phone Number',
      name: 'invalidPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `It was rented`
  String get rented {
    return Intl.message(
      'It was rented',
      name: 'rented',
      desc: '',
      args: [],
    );
  }

  /// `Enter youtube link here`
  String get enterYoutubeLinkHere {
    return Intl.message(
      'Enter youtube link here',
      name: 'enterYoutubeLinkHere',
      desc: '',
      args: [],
    );
  }

  /// `Location`
  String get location {
    return Intl.message(
      'Location',
      name: 'location',
      desc: '',
      args: [],
    );
  }

  /// `Ownership Type`
  String get ownershipType {
    return Intl.message(
      'Ownership Type',
      name: 'ownershipType',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
