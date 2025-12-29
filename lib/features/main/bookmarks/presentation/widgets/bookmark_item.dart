import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:styled_text/styled_text.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../../domain/entities/bookmarks_entity.dart';
import '../manager/bookmarks_cubit.dart';

class BookmarkItem extends StatefulWidget {
  final BookmarkDetailsEntity bookmarkDetails;

  const BookmarkItem({
    required this.bookmarkDetails,
    super.key,
  });

  @override
  State<BookmarkItem> createState() => _BookmarkItemState();
}

class _BookmarkItemState extends State<BookmarkItem> {
  Future<String>? addressFuture;

  @override
  void initState() {
    super.initState();
    fetchAddress();
  }

  void fetchAddress() {
    setState(() {
      addressFuture = BookmarksCubit.get(context).getAddressFromLatLng(
        double.parse(widget.bookmarkDetails.unit!.location!.lat ?? ""),
        double.parse(widget.bookmarkDetails.unit!.location!.long ?? ""),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bookmarksCubit = BookmarksCubit.get(context);
    return GestureDetector(
      onTap: () => context.pushNamed(
        unitDetailsPageRoute,
        arguments: UnitDetailsArgs(
          unitDetails: widget.bookmarkDetails.unit!,
        ),
      ),
      child: Container(
        padding: const EdgeInsetsDirectional.all(Dimensions.p8),
        decoration: BoxDecoration(
          color: context.customColors.primaryColor.shade100,
          borderRadius: BorderRadius.all(
            Radius.circular(
              Dimensions.r25,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            imageStack(
              context,
              widget.bookmarkDetails.unit!.images!.isNotEmpty ? widget.bookmarkDetails.unit!.images![0].path ?? "" : "",
              widget.bookmarkDetails.unit!.price ?? "0",
              widget.bookmarkDetails.id ?? 1,
            ),
            hGap10,
            Text(
              widget.bookmarkDetails.unit!.name ?? "",
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: context.customColors.onSecondary,
              ),
            ),
            hGap10,
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  num.parse(
                          widget.bookmarkDetails.unit!.reviewsAvgRating ?? "0")
                      .roundToDecimalPlaces(1)
                      .toString(),
                  style: CustomTextStyle.kTextStyleF8.copyWith(
                    color: context.customColors.onPrimarySubtitle,
                    fontWeight: Dimensions.w700Bold,
                  ),
                ),
                wGap5,
                Icon(
                  MdiIcons.star,
                  color: Colors.yellow,
                  size: 14.sp,
                ),
              ],
            ),
            hGap10,
            FutureBuilder(
              future: addressFuture,
              builder: (context, snapshot) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    MdiIcons.mapMarker,
                    size: 14.sp,
                  ),
                  wGap5,
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: context.queryWidth * 0.2
                    ),
                    child: Text(
                     bookmarksCubit.address ,
                      style: CustomTextStyle.kTextStyleF8.copyWith(
                        color: context.customColors.onPrimarySubtitle,
                      ),
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget imageStack(
    BuildContext context, String image, String price, num bookmarkId) {
  final bookmarksCubit = BookmarksCubit.get(context);
  return Stack(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.all(
          Radius.circular(
            Dimensions.r15,
          ),
        ),
        child: CachedNetworkImageWrapper(
          imageUrl: "${ApiConstants.imageUrl}$image",
          height: 160.h,
          width: 170.w,
          fit: BoxFit.cover,
        ),
      ),
      Positioned(
        bottom: 0,
        left: 0,
        child: Container(
          padding: const EdgeInsetsDirectional.all(Dimensions.p8),
          margin: const EdgeInsetsDirectional.all(Dimensions.m8),
          decoration: BoxDecoration(
            color: context.customColors.secondaryColor.shade100,
            borderRadius: BorderRadius.all(
              Radius.circular(
                Dimensions.r8,
              ),
            ),
          ),
          child: Center(
            child: StyledText(
              text: S.of(context).pricePerMonth(
                    shortCurrencyFormat(
                      S.of(context).iqd,
                      S.of(context).iqd,
                      "ar_IQ",
                      double.parse(price),
                    ),
                  ),
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: context.customColors.onPrimary,
                fontWeight: Dimensions.w700Bold,
              ),
              tags: {
                "a": StyledTextTag(
                  style: CustomTextStyle.kTextStyleF6.copyWith(
                    color: context.customColors.onPrimary,
                    fontWeight: Dimensions.w700Bold,
                  ),
                ),
              },
            ),
          ),
        ),
      ),
      Positioned(
        top: 0,
        right: 0,
        child: GestureDetector(
          onTap: () {
            bookmarksCubit.removeBookmark(bookmarkId);
          },
          child: Container(
            margin: const EdgeInsetsDirectional.all(Dimensions.m8),
            height: 25.r,
            width: 25.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.customColors.accentColor,
            ),
            child: Icon(
              MdiIcons.heartOutline,
              size: 11.r,
              color: context.customColors.primaryColor,
            ),
          ),
        ),
      )
    ],
  );
}
