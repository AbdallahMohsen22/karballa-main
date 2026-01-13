import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';
import '../manager/unit/unit_cubit.dart';

class UnitContainer extends StatefulWidget {
  final UnitDetailsEntity unitDetails;

  const UnitContainer({
    required this.unitDetails,
    super.key,
  });

  @override
  State<UnitContainer> createState() => _UnitContainerState();
}

class _UnitContainerState extends State<UnitContainer> {
  Future<String>? addressFuture;

  @override
  void initState() {
    super.initState();
    fetchAddress();
  }

  void fetchAddress() {
    setState(() {
      addressFuture = UnitCubit.get(context).getAddressFromLatLng(
          double.parse(widget.unitDetails.location?.lat ?? "0"),
          double.parse(widget.unitDetails.location?.long ?? "0"));
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (AppVars.isLoggedIn) {
          context.pushNamed(
            unitDetailsPageRoute,
            arguments: UnitDetailsArgs(
              unitDetails: widget.unitDetails,
            ),
          );
        } else {
          context.pushNamed(
            loginPageRoute,
          );
        }
      },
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
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    widget.unitDetails.isDistinct == 0
                        ? const SizedBox.shrink()
                        : Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: context.queryWidth * 0.4,
                                padding: const EdgeInsetsDirectional.all(
                                    Dimensions.p4),
                                decoration: BoxDecoration(
                                  color: context.customColors.secondaryColor,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(
                                      Dimensions.r12,
                                    ),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    S.of(context).featured,
                                    style:
                                        CustomTextStyle.kTextStyleF16.copyWith(
                                      color: context.customColors.onPrimary,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              hGap5,
                            ],
                          ),
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.all(
                            Radius.circular(
                              Dimensions.r25,
                            ),
                          ),
                          child: CachedNetworkImageWrapper(
                            imageUrl: widget.unitDetails.images!.isNotEmpty
                                ? "${ApiConstants.imageUrl}${widget.unitDetails.images![0].path ?? ""}"
                                : "",
                            height: context.queryHeight * 0.12,
                            width: context.queryWidth * 0.4,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: 0,
                          child: Padding(
                              padding: const EdgeInsetsDirectional.all(
                                  Dimensions.p16),
                              child: Icon(
                                MdiIcons.heart,
                                size: 15.r,
                                color: context.customColors.primaryColor,
                              )),
                        ),
                        widget.unitDetails.category == null
                            ? const SizedBox.shrink()
                            : Positioned(
                                bottom: -10,
                                child: Container(
                                  width: 70.w,
                                  height: 30.h,
                                  padding: const EdgeInsetsDirectional.all(
                                      Dimensions.p4),
                                  margin: const EdgeInsetsDirectional.all(
                                      Dimensions.m16),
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
                                          ? widget.unitDetails.category!
                                                  .nameEn ??
                                              ""
                                          : widget.unitDetails.category!
                                                  .nameAr ??
                                              "",
                                      style:
                                          CustomTextStyle.kTextStyleF15.copyWith(
                                        color: context.customColors.onPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                      ],
                    ),
                    hGap5,
                    Container(
                      width: context.queryWidth * 0.4,
                      padding: const EdgeInsetsDirectional.all(Dimensions.p4),
                      decoration: BoxDecoration(
                        color: context.customColors.secondaryColor,
                        borderRadius: BorderRadius.all(
                          Radius.circular(
                            Dimensions.r12,
                          ),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          widget.unitDetails.productTypeId == 2
                              ? "${shortCurrencyFormat(S.of(context).iqd, S.of(context).iqd, "ar_IQ", double.parse(widget.unitDetails.price ?? "0"))}/${S.of(context).month}"
                              : shortCurrencyFormat(
                                  S.of(context).iqd,
                                  S.of(context).iqd,
                                  "ar_IQ",
                                  double.parse(
                                      widget.unitDetails.price ?? "0")),
                          style: CustomTextStyle.kTextStyleF16.copyWith(
                            color: context.customColors.onPrimary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  ],
                ),
                wGap20,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    hGap10,
                    ConstrainedBox(
                      constraints:
                          BoxConstraints(maxWidth: context.queryWidth * 0.4),
                      child: Text(
                        widget.unitDetails.name ?? "",
                        style: CustomTextStyle.kTextStyleF15.copyWith(
                          color: context.customColors.onSecondary,
                        ),
                      ),
                    ),
                    hGap5,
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
                          num.parse(widget.unitDetails.reviewsAvgRating ??
                                  "0.0000")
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
                            constraints: BoxConstraints(
                                maxWidth: context.queryWidth * 0.4),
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
                  ],
                ),
              ],
            ),
            hGap10,
            _infoBottomContainer(
              context,
              widget.unitDetails.createdAt ?? DateTime.now(),
              widget.unitDetails.id ?? 0,
              widget.unitDetails.owner?.phone ?? "+0123456789",
              widget.unitDetails.description ?? "",
              widget.unitDetails.price ?? "0",
              widget.unitDetails.shareNumber ?? 0,
              widget.unitDetails.owner?.role == "real estate office"
                  ? widget.unitDetails.owner?.officeName ?? ""
                  : "${widget.unitDetails.owner?.firstName ?? ""} ${widget.unitDetails.owner?.lastName ?? ""}",
            ),
          ],
        ),
      ),
    );
  }
}

Widget _infoBottomContainer(
    BuildContext context,
    DateTime? createdAt,
    num? id,
    String phone,
    String description,
    String price,
    num? shareNumber,
    String? ownerName) {
  return Container(
    padding: const EdgeInsetsDirectional.symmetric(
        horizontal: Dimensions.p8, vertical: Dimensions.p4),
    decoration: BoxDecoration(
      color: context.customColors.accentColor,
      borderRadius: BorderRadius.all(
        Radius.circular(
          Dimensions.r18,
        ),
      ),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (ownerName != null && ownerName.trim().isNotEmpty)
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.person,
                  size: 20.sp,
                ),
                hGap5,
                Text(
                  ownerName,
                  textAlign: TextAlign.center,
                  style: CustomTextStyle.kTextStyleF15,
                ),
              ],
            ),
          ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                MdiIcons.timerOutline,
                size: 20.sp,
              ),
              hGap5,
              Text(
                createdAt?.stringFormat(
                      DateFormatType.timeAgo,
                    ) ??
                    "",
                textAlign: TextAlign.center,
                style: CustomTextStyle.kTextStyleF15,
              ),
            ],
          ),
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                MdiIcons.share,
                size: 20.sp,
              ),
              hGap5,
              Text(
                "# ${shareNumber ?? 0}",
                textAlign: TextAlign.center,
                style: CustomTextStyle.kTextStyleF15,
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            final String phoneNumber = phone;
            final String message =
                S.of(context).whatsappMessage(description, price, id!);
            final String encodedMessage = Uri.encodeComponent(message);

            IntentUtils.openBrowserURL(
                url: "https://wa.me/$phoneNumber?text=$encodedMessage");
          },
          child: Container(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: Dimensions.p8,
              vertical: Dimensions.p8,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF25D366),
              borderRadius: BorderRadius.all(
                Radius.circular(
                  Dimensions.r12,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  MdiIcons.whatsapp,
                  color: Colors.black,
                ),
                wGap10,
                Text(
                  S.of(context).whatsappChat,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
