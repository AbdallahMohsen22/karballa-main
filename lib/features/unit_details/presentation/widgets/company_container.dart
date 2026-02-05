import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/core.dart';
import '../../../../gen/assets.gen.dart';

class CompanyContainer extends StatelessWidget {
  final OwnerEntity owner;
  const CompanyContainer({
    required this.owner,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.all(Dimensions.p16),
      decoration: BoxDecoration(
        color: AppColors.primaryWhite.shade100,
        borderRadius: BorderRadius.all(
          Radius.circular(Dimensions.r20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ClipOval(
                child: CachedNetworkImageWrapper(
                  imageUrl: (owner.image != null && owner.image!.isNotEmpty)
                      ? "${ApiConstants.imageUrl}${owner.image}"
                      : "https://picsum.photos/seed/picsum/200/300",
                  height: 39.r,
                  width: 39.r,
                  fit: BoxFit.cover,
                ),
              ),
              wGap20,
              Text(
                owner.role == "real estate office"
                    ? owner.officeName ?? ""
                    : "${owner.firstName ?? ""} ${owner.lastName ?? ""}",
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: context.customColors.onSecondary,
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () => IntentUtils.makePhoneCall(owner.phone ?? ""),
            child: SvgPicture.asset(
              AppImages.svgs.phone.path,
              height: 20.r,
              width: 20.r,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
