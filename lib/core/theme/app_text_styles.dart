import 'package:flutter/material.dart';

import '../core.dart';

class CustomTextStyle {
  CustomTextStyle._();

  static final medium = TextStyle(
    fontWeight: Dimensions.w600SemiBold,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.onPrimaryDark,
  );

  static TextStyle kTextStyleF4 = TextStyle(
    fontSize: Dimensions.f4,
  ).merge(medium);

  static TextStyle kTextStyleF5 = TextStyle(
    fontSize: Dimensions.f5,
  ).merge(medium);

  static TextStyle kTextStyleF6 = TextStyle(
    fontSize: Dimensions.f6,
  ).merge(medium);

  static TextStyle kTextStyleF7 = TextStyle(
    fontSize: Dimensions.f7,
  ).merge(medium);

  static TextStyle kTextStyleF8 = TextStyle(
    fontSize: Dimensions.f8,
  ).merge(medium);

  static TextStyle kTextStyleF9 = TextStyle(
    fontSize: Dimensions.f9,
  ).merge(medium);

  static TextStyle kTextStyleF10 = TextStyle(
    fontSize: Dimensions.f10,
  ).merge(medium);

  static TextStyle kTextStyleF11 = TextStyle(
    fontSize: Dimensions.f11,
  ).merge(medium);

  static TextStyle kTextStyleF12 = TextStyle(
    fontSize: Dimensions.f12,
  ).merge(medium);

  static TextStyle kTextStyleF13 = TextStyle(
    fontSize: Dimensions.f13,
  ).merge(medium);

  static TextStyle kTextStyleF14 = TextStyle(
    fontSize: Dimensions.f14,
  ).merge(medium);

  static TextStyle kTextStyleF15 = TextStyle(
    fontSize: Dimensions.f15,
  ).merge(medium);

  static TextStyle kTextStyleF16 = TextStyle(
    fontSize: Dimensions.f16,
  ).merge(medium);

  static TextStyle kTextStyleF17 = TextStyle(
    fontSize: Dimensions.f17,
  ).merge(medium);

  static TextStyle kTextStyleF18 = TextStyle(
    fontSize: Dimensions.f18,
  ).merge(medium);

  static TextStyle kTextStyleF20 = TextStyle(
    fontSize: Dimensions.f20,
  ).merge(medium);

  static TextStyle kTextStyleF22 = TextStyle(
    fontSize: Dimensions.f22,
  ).merge(medium);

  static TextStyle kTextStyleF24 = TextStyle(
    fontSize: Dimensions.f24,
  ).merge(medium);

  static TextStyle kTextStyleF25 = TextStyle(
    fontSize: Dimensions.f25,
  ).merge(medium);

  static TextStyle kTextStyleF26 = TextStyle(
    fontSize: Dimensions.f26,
  ).merge(medium);

  static TextStyle kTextStyleF28 = TextStyle(
    fontSize: Dimensions.f28,
  ).merge(medium);

  static TextStyle kTextStyleF30 = TextStyle(
    fontSize: Dimensions.f30,
  ).merge(medium);

  static TextStyle kTextStyleF32 = TextStyle(
    fontSize: Dimensions.f32,
  ).merge(medium);

  static TextStyle kTextStyleF34 = TextStyle(
    fontSize: Dimensions.f34,
  ).merge(medium);

  static TextStyle kTextStyleF36 = TextStyle(
    fontSize: Dimensions.f36,
  ).merge(medium);

  static TextStyle kFormFieldTextStyle = TextStyle(
    fontSize: Dimensions.f14,
    fontWeight: Dimensions.w700Bold,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.primaryWhite.shade900,
  );

  static TextStyle kBtnTextStyle = TextStyle(
    fontSize: Dimensions.f15,
    fontWeight: Dimensions.w500Medium,
    fontFamily: UiConstants.mainFontFamily,
    color: AppColors.onAccent,
  );

  static TextStyle kPinTextStyle = TextStyle(
    fontSize: Dimensions.f20,
    fontWeight: Dimensions.w500Medium,
    fontFamily: UiConstants.mainFontFamily,
  );
}
