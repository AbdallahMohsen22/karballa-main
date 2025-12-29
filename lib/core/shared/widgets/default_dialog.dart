import 'package:flutter/material.dart';

import '../../../core/core.dart';

class DefaultAlertDialog extends StatelessWidget {
  final String title;
  final String btn1;
  final String btn2;
  final VoidCallback? onPressed1;
  final VoidCallback? onPressed2;

  const DefaultAlertDialog({
    required this.btn1,
    required this.btn2,
    required this.title,
    super.key,
    this.onPressed1,
    this.onPressed2,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: context.customColors.primaryColor,
      content: Text(
        title,
        style: CustomTextStyle.kTextStyleF18.copyWith(
          color: context.customColors.secondaryColor,
        ),
        textAlign: TextAlign.center,
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Flexible(
              child: ElevatedButton(
                onPressed: onPressed1,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      context.customColors.secondaryColor, // Background color
                ),
                child: Text(
                  btn1,
                  style: TextStyle(
                    color: context.customColors.primaryColor,
                  ),
                ),
              ),
            ),
            wGap10,
            Flexible(
              child: ElevatedButton(
                onPressed: onPressed2,
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.customColors.secondaryColor,
                ),
                child: Text(
                  btn2,
                  style: TextStyle(
                    color: context.customColors.primaryColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
