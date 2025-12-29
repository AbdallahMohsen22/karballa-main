import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';

import '../../core.dart';

class CustomBtn extends StatelessWidget {
  final Stream stream;
  final bool condition;
  final String label;
  final VoidCallback onPressed;
  final bool isUpperCase;
  final double? borderRadius;
  final Color? bgColor;
  final Color? fgColor;
  final Color? borderColor;
  final TextStyle? textStyle;
  final ButtonStyle? btnStyle;

  const CustomBtn({
    required this.stream,
    required this.condition,
    required this.label,
    required this.onPressed,
    super.key,
    this.isUpperCase = false,
    this.borderRadius,
    this.fgColor,
    this.bgColor,
    this.borderColor,
    this.textStyle,
    this.btnStyle,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: stream,
        builder: (context, snapshot) {
          return ConditionalBuilder(
            condition: condition,
            builder: (context) => ElevatedButton(
              onPressed: snapshot.hasData ? onPressed : null,
              style: btnStyle,
              child: Text(
                isUpperCase ? label.toUpperCase() : label,
                style: textStyle ?? CustomTextStyle.kBtnTextStyle,
                // textAlign: TextAlign.center,
              ),
            ),
            fallback: (context) => const Center(
              child: CircularProgressIndicator(
                color: AppColors.secondaryDarkBlue,
              ),
            ),
          );
        });
  }
}
