import 'package:flutter/material.dart';

import '../../../../../core/core.dart';
import '../../domain/entities/product_types_entity.dart';

class TypeContainer extends StatelessWidget {
  final ProductTypeDataEntity type;
  final bool isSelected;

  const TypeContainer({
    required this.type,
    required this.isSelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.queryWidth * 0.2,
      padding: const EdgeInsetsDirectional.all(Dimensions.p8),
      decoration: BoxDecoration(
        color: isSelected
            ? context.customColors.secondaryColor
            : context.customColors.primaryColor.shade200,
        borderRadius: BorderRadius.all(
          Radius.circular(
            Dimensions.r5,
          ),
        ),
      ),
      child: Center(
        child: Text(
          isEnglish() ? type.nameEn ?? "" : type.nameAr ?? "",
          style: CustomTextStyle.kTextStyleF15.copyWith(
            color: isSelected
                ? context.customColors.onAccent
                : context.customColors.onPrimaryDark,
          ),
        ),
      ),
    );
  }
}
