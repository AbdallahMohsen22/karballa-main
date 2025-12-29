import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../gen/fonts.gen.dart';
import '../core.dart';

sealed class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    fontFamily: FontFamily.uRWGeometric,
    scaffoldBackgroundColor: AppColors.primaryWhite[250],
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryWhite,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.p10.w,
          vertical: Dimensions.p10.h,
        ),
        minimumSize: Size(
          double.infinity,
          0.07.sh,
        ),
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            color: AppColors.secondaryDarkBlue,
          ),
          borderRadius: BorderRadius.circular(
            Dimensions.r8,
          ),
        ),
        backgroundColor: AppColors.secondaryDarkBlue,
        foregroundColor: AppColors.onPrimary,
        textStyle: CustomTextStyle.kBtnTextStyle,
        // alignment: Alignment.center,
      ),
    ),
      inputDecorationTheme: InputDecorationTheme(
        isDense: true,
        labelStyle: CustomTextStyle.kFormFieldTextStyle,
        hintStyle: CustomTextStyle.kFormFieldTextStyle,
        errorStyle: CustomTextStyle.kTextStyleF12.copyWith(
          color: AppColors.errorColor,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            Dimensions.r10,
          ),
          borderSide: const BorderSide(
            color: AppColors.outlineColor,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r10,),
          borderSide: const BorderSide(
            color: AppColors.outlineColor,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r10,),
          borderSide: const BorderSide(
            color: AppColors.outlineColor,
          ),
        ),
        fillColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            return AppColors.primaryWhite.shade100;
          }
          return AppColors.outlineColor;
        }),
        filled: true,
      ),
  );

/*  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    fontFamily: FontFamily.roboto,
    scaffoldBackgroundColor: AppColors.dSurfaceColor,
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: AppColors.primaryWhite.shade900,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.p10.w,
          vertical: Dimensions.p10.h,
        ),
        minimumSize: Size(
          double.infinity,
          0.07.sh,
        ),
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            color: AppColors.secondaryDarkBlue,
          ),
          borderRadius: BorderRadius.circular(
            Dimensions.r12,
          ),
        ),
        backgroundColor: AppColors.secondaryDarkBlue,
        foregroundColor: AppColors.lSurfaceContainerLowest,
        textStyle: CustomTextStyle.kBtnTextStyle,
        // alignment: Alignment.center,
      ),
    ),
      inputDecorationTheme: InputDecorationTheme(
        isDense: true,
        labelStyle: CustomTextStyle.kFormFieldTextStyle,
        hintStyle: CustomTextStyle.kFormFieldTextStyle,
        errorStyle: CustomTextStyle.kTextStyleF12.copyWith(
          color: AppColors.errorColor,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            Dimensions.r20,
          ),
          borderSide: const BorderSide(
            color: AppColors.dOutline,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r20,),
          borderSide: const BorderSide(
            color: AppColors.dOutline,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.r20,),
          borderSide: const BorderSide(
            color: AppColors.dOutline,
          ),
        ),
        fillColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            return AppColors.primaryWhite.shade700;
          }
          return AppColors.dSurfaceContainerLowest;
        }),
        filled: true,
      ),
  );*/


}