import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:styled_text/styled_text.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';
import '../manager/product_types_cubit.dart';

class UnitItem extends StatefulWidget {
  final UnitDetailsEntity unitDetails;

  const UnitItem({
    required this.unitDetails,
    super.key,
  });

  @override
  State<UnitItem> createState() => _UnitItemState();
}

class _UnitItemState extends State<UnitItem> {
  Future<String>? addressFuture;

  @override
  void initState() {
    super.initState();
    fetchAddress();
  }

  void fetchAddress() {
    setState(() {
      addressFuture = ProductTypesCubit.get(context).getAddressFromLatLng(
          double.parse(widget.unitDetails.location?.lat ?? "0"),
          double.parse(widget.unitDetails.location?.long ?? "0"));
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed(
        unitDetailsPageRoute,
        arguments: UnitDetailsArgs(
          unitDetails: widget.unitDetails,
        ),
      ),
      child: Container(
        margin: const EdgeInsetsDirectional.symmetric(vertical: Dimensions.m10),
        decoration: BoxDecoration(
          color: AppColors.primaryWhite.shade100,
          borderRadius: BorderRadius.all(
            Radius.circular(
              Dimensions.r25,
            ),
          ),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.all(
                    Radius.circular(
                      Dimensions.r25,
                    ),
                  ),
                  child: CachedNetworkImageWrapper(
                    imageUrl: widget.unitDetails.images!.isNotEmpty ?
                        "${ApiConstants.imageUrl}${widget.unitDetails.images![0].path}" : "",
                    height: context.queryHeight * 0.12,
                    width: context.queryWidth * 0.4,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 0,
                  child: Padding(
                      padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                      child: Icon(
                        MdiIcons.heart,
                        size: 15.r,
                        color: context.customColors.primaryColor,
                      )),
                ),
                Positioned(
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsetsDirectional.all(Dimensions.p4),
                    margin: const EdgeInsetsDirectional.all(Dimensions.m16),
                    decoration: BoxDecoration(
                      color: AppColors.accentGold,
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          Dimensions.r8,
                        ),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        Intl.getCurrentLocale() == "en"
                            ? widget.unitDetails.category!.nameEn ?? ""
                            : widget.unitDetails.category!.nameAr ?? "",
                        style: CustomTextStyle.kTextStyleF8.copyWith(
                          color: context.customColors.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            wGap20,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints:
                      BoxConstraints(maxWidth: context.queryWidth * 0.4),
                  child: Text(
                    widget.unitDetails.name ?? "",
                    style: CustomTextStyle.kTextStyleF12.copyWith(
                      color: context.customColors.onSecondary,
                    ),
                  ),
                ),
                hGap10,
                Row(
                  children: [
                    SvgPicture.asset(
                      AppImages.svgs.star.path,
                      height: 9.r,
                      width: 9.r,
                      fit: BoxFit.cover,
                    ),
                    wGap10,
                    Text(
                      num.parse(widget.unitDetails.reviewsAvgRating ?? "0")
                          .roundToDecimalPlaces(1)
                          .toString(),
                      style: CustomTextStyle.kTextStyleF8.copyWith(
                        fontWeight: Dimensions.w700Bold,
                        color: context.customColors.onSecondary,
                      ),
                    ),
                  ],
                ),
                hGap5,
                Row(
                  children: [
                    SvgPicture.asset(
                      AppImages.svgs.mapPin.path,
                      height: 9.r,
                      width: 9.r,
                      fit: BoxFit.cover,
                    ),
                    wGap10,
                    FutureBuilder(
                      future: addressFuture,
                      builder: (context, snapshot) => ConstrainedBox(
                        constraints:
                            BoxConstraints(maxWidth: context.queryWidth * 0.4),
                        child: Text(
                          snapshot.data ?? "",
                          style: CustomTextStyle.kTextStyleF8.copyWith(
                            fontWeight: Dimensions.w700Bold,
                            color: context.customColors.onSecondary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                hGap5,
                StyledText(
                  text: widget.unitDetails.productTypeId == 2
                      ? S.of(context).pricePerMonth(shortCurrencyFormat(
                      S.of(context).iqd,
                      S.of(context).iqd,
                      "ar_IQ",
                      double.parse(widget.unitDetails.price ?? "0")))
                      : shortCurrencyFormat(
                      S.of(context).iqd,
                      S.of(context).iqd,
                      "ar_IQ",
                      double.parse(widget.unitDetails.price ?? "0")),
                  style: CustomTextStyle.kTextStyleF16.copyWith(
                    color: context.customColors.onAccent,
                  ),
                  tags: {
                    "a": StyledTextTag(
                      style: CustomTextStyle.kTextStyleF10.copyWith(
                        color: context.customColors.onAccent,
                      ),
                    )
                  },
                ),
                hGap5,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(MdiIcons.clock, size: 10.r, color: context.customColors.onSecondary,),
                    wGap10,
                    Text(
                      widget.unitDetails.createdAt?.stringFormat(DateFormatType.timeAgo) ?? "",
                      style: CustomTextStyle.kTextStyleF8.copyWith(
                        fontWeight: Dimensions.w300Light,
                        color: context.customColors.onSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
