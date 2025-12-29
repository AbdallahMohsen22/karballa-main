import 'package:flutter/material.dart';

/*
Color converter: https://www.w3schools.com/colors/colors_converter.asp
Transparency list
100% FF
95%	F2
90%	E6
85%	D9
80%	CC
75%	BF
70%	B3
65%	A6
60%	99
55%	8C
50%	80
45%	73
40%	66
35%	59
30%	4D
25%	40
20%	33
15%	26
10%	1A
5% 0D
0% (transparent) 00
*/

/// {@template app_colors}
/// Colors class for colors which provides direct access with static fields.
/// {@endtemplate}
class AppColors {
  AppColors._();

  /// Primary
  static const Map<int, Color> _primarySwatch = {
    50: Color(0xFFFFFFFF), // Color: #FFFFFF
    100: Color(0xFFF5F4F8), // Color: #F5F4F8
    200: Color(0xFFEBEBF5), // Color: #EBEBF5
    250: Color(0xFFFCFCFC), // Color: #FCFCFC
    300: Color(0xFFA1A5C1), // Color: #A1A5C1
    400: Color(0xFF9397BD), // Color: #9397BD
    500: Color(0xFF53587A), // Color: #9397BD
    900: Color(0xFF000000), // Color: #000000
  };

  /// Color: #FFFFFF Shade50
  static const primaryWhite = MaterialColor(0xFFFFFFFF, _primarySwatch);

  ///Secondary
  static const Map<int, Color> _secondarySwatch = {
    100: Color(0xFF1F4C6B), // Color: #1F4C6B
    500: Color(0xFF006599), // Color: #006599
  };

  /// Color: #006599 Shade500
  static const secondaryDarkBlue =
      MaterialColor(0xFF006599, _secondarySwatch);


  /// Tertiary
  static const Map<int, Color> _accentSwatch = {
    500: Color(0xFFFBC155), // Color: #FBC155
  };
  /// Color: #FBC155 Shade500
  static const accentGold =
      MaterialColor(0xFFFBC155, _accentSwatch);

  /// Other
  /// Color: #FFFFFF
  static const Color onPrimary = Color(0xFFFFFFFF);

  /// Color: #EBEBF5
  static const Color onPrimaryVariant = Color(0xFFEBEBF5);

  /// Color: #EBEBF5
  static const Color onPrimarySubtitle = Color(0xFF000000);

  /// Color: #00000
  static const Color onPrimaryDark = Color(0xFF000000);

  /// Color: #01112F
  static const Color onSecondary = Color(0xFF006599);

  /// Color: #31D8CA
  static const Color onAccent = Color(0xFFFBC155);


  /// Color: #2962FF
  static const Color infoColor = Color(0xFF2962FF);

  /// Color: #82DD55
  static const Color successColor = Color(0xFF82DD55);

  /// Color: #EDB95E
  static const Color warningColor = Color(0xFFEDB95E);

  /// Color: #BA1A1A
  static const Color errorColor = Color(0xFFE40000);

  /// Color: #FFDAD6
  static const Color errorContainerColor = Color(0xFFFFDAD6);

  /// Color: #F5F4F8
  static const Color outlineColor = Color(0xFFF5F4F8);
}