import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/core.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../generated/l10n.dart';
import '../manager/featured_ads_cubit.dart';

class FeaturedAdItem extends StatefulWidget {
  final UnitDetailsEntity featuredAdDetails;
  const FeaturedAdItem({required this.featuredAdDetails, super.key});

  @override
  State<FeaturedAdItem> createState() => _FeaturedAdItemState();
}

class _FeaturedAdItemState extends State<FeaturedAdItem> {
  Future<String>? addressFuture;

  @override
  void initState() {
    super.initState();
    // fetchAddress();
  }

  void fetchAddress() {
    setState(() {
      addressFuture = FeaturedAdsCubit.get(context).getAddressFromLatLng(
          double.parse(widget.featuredAdDetails.location?.lat ?? "0"),
          double.parse(widget.featuredAdDetails.location?.long ?? "0"));
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed(
        unitDetailsPageRoute,
        arguments: UnitDetailsArgs(
          unitDetails: widget.featuredAdDetails,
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
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    widget.featuredAdDetails.isDistinct == 0 ? const SizedBox.shrink() : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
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
                              S.of(context).featured,
                              style: CustomTextStyle.kTextStyleF16.copyWith(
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
                            imageUrl: widget.featuredAdDetails.images!.isNotEmpty
                                ? "${ApiConstants.imageUrl}${widget.featuredAdDetails.images![0].path ?? ""}"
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
                        Positioned(
                          bottom: 0,
                          child: Container(
                            padding:
                            const EdgeInsetsDirectional.all(Dimensions.p4),
                            margin:
                            const EdgeInsetsDirectional.all(Dimensions.m16),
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
                                    ? widget.featuredAdDetails.category!.nameEn ?? ""
                                    : widget.featuredAdDetails.category!.nameAr ?? "",
                                style: CustomTextStyle.kTextStyleF8.copyWith(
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
                          widget.featuredAdDetails.productTypeId == 2
                              ? "${widget.featuredAdDetails.price}\n${S.of(context).iqd}/${S.of(context).month}"
                              : "${widget.featuredAdDetails.price}\n${S.of(context).iqd}",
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
                        widget.featuredAdDetails.name ?? "",
                        style: CustomTextStyle.kTextStyleF12.copyWith(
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
                          num.parse(widget.featuredAdDetails.reviewsAvgRating ??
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
              widget.featuredAdDetails.createdAt ?? DateTime.now(),
              widget.featuredAdDetails.id ?? 0,
              widget.featuredAdDetails.owner!.phone ?? "+0123456789",
              widget.featuredAdDetails.description ?? "",
              widget.featuredAdDetails.price ?? "",
            ),
          ],
        ),
      ),
    );
  }
}

Widget _infoBottomContainer(
    BuildContext context, DateTime? createdAt, num? id, String phone, String description, String price) {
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
      children: [
        Expanded(
          child: Column(
            children: [
              Icon(
                MdiIcons.timerOutline,
              ),
              hGap5,
              Text(
                createdAt?.stringFormat(
                  DateFormatType.timeAgo,
                ) ??
                    "",
              ),
            ],
          ),
        ),
        wGap20,
        Expanded(
          child: Column(
            children: [
              Icon(
                MdiIcons.share,
              ),
              hGap5,
              Text("# $id"),
            ],
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () {
            final String phoneNumber = phone;
            final String message = S.of(context).whatsappMessage(description, price, id!);
            final String encodedMessage =
            Uri.encodeComponent(message);

            IntentUtils.openBrowserURL(
                url:
                "https://wa.me/$phoneNumber?text=$encodedMessage");
          },
          child: Container(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: Dimensions.p16,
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
                  color: Colors.white,
                ),
                wGap10,
                Text(
                  S.of(context).whatsappChat,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: Colors.white,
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