import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/core.dart';

class IconContainer extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  const IconContainer({required this.icon, required this.iconColor, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(Dimensions.m30),
      height: 50.r,
      width: 50.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.customColors.primaryColor,
      ),
      child: Icon(
        icon,
        size: 22.r,
        color: iconColor,
      ),
    );
  }
}
