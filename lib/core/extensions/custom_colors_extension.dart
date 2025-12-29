import 'package:flutter/material.dart';

import '../core.dart';

class CustomColors {
  const CustomColors._({
    required this.primaryColor,
    required this.secondaryColor,
    required this.accentColor,
    required this.errorColor,
    required this.warningColor,
    required this.successColor,
    required this.onPrimary,
    required this.onPrimaryVariant,
    required this.onPrimarySubtitle,
    required this.onPrimaryDark,
    required this.onSecondary,
    required this.onAccent,
  });

  final MaterialColor primaryColor;
  final MaterialColor secondaryColor;
  final MaterialColor accentColor;
  final Color errorColor;
  final Color warningColor;
  final Color successColor;
  final Color onPrimary;
  final Color onPrimaryVariant;
  final Color onPrimarySubtitle;
  final Color onPrimaryDark;
  final Color onSecondary;
  final Color onAccent;

  factory CustomColors._light() {
    return const CustomColors._(
      primaryColor: AppColors.primaryWhite,
      secondaryColor: AppColors.secondaryDarkBlue,
      accentColor: AppColors.accentGold,
      errorColor: AppColors.errorColor,
      warningColor: AppColors.warningColor,
      successColor: AppColors.successColor,
      onPrimary: AppColors.onPrimary,
      onPrimaryVariant: AppColors.onPrimaryVariant,
      onPrimarySubtitle: AppColors.onPrimarySubtitle,
      onPrimaryDark: AppColors.onPrimaryDark,
      onSecondary: AppColors.onSecondary,
      onAccent: AppColors.onAccent,
    );
  }

  factory CustomColors._dark() {
    return const CustomColors._(
      primaryColor: AppColors.primaryWhite,
      secondaryColor: AppColors.secondaryDarkBlue,
      accentColor: AppColors.accentGold,
      errorColor: AppColors.errorColor,
      warningColor: AppColors.warningColor,
      successColor: AppColors.successColor,
      onPrimary: AppColors.onPrimary,
      onPrimaryVariant: AppColors.onPrimaryVariant,
      onPrimarySubtitle: AppColors.onPrimarySubtitle,
      onPrimaryDark: AppColors.onPrimaryDark,
      onSecondary: AppColors.onSecondary,
      onAccent: AppColors.onAccent,
    );
  }
}

extension CustomColorsExtension on ThemeData {
  CustomColors get customColors {
    if (brightness == Brightness.dark) return CustomColors._dark();
    return CustomColors._light();
  }
}
