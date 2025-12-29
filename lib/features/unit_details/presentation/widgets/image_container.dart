import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/core.dart';

class ImageContainer extends StatelessWidget {
  final ImageEntity image;

  const ImageContainer({
    required this.image,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(
            Dimensions.r50,
          ),
        ),
        border: Border.all(
          color: context.customColors.primaryColor,
          width: 10.r,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.all(
          Radius.circular(
            Dimensions.r50,
          ),
        ),
        child: CachedNetworkImageWrapper(
          imageUrl: "${ApiConstants.imageUrl}${image.path}",
          height: context.queryHeight * 0.46,
          width: context.queryWidth,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
