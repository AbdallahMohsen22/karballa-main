import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:karballa/features/search/domain/entities/search_entity.dart';
import 'package:styled_text/styled_text.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';


class SearchItem extends StatefulWidget {
  final SearchPropertyDetailsEntity propertyDetails;

  const SearchItem({
    required this.propertyDetails,
    super.key,
  });

  @override
  State<SearchItem> createState() => _SearchItemState();
}

class _SearchItemState extends State<SearchItem> {
  /*@override
  void initState() {
    MyAdsCubit.get(context).getAddressFromLatLng(
      double.parse(widget.propertyDetails.location!.lat!),
      double.parse(widget.propertyDetails.location!.long!),
    );
    super.initState();
  }*/

  @override
  Widget build(BuildContext context) {
    // final myAdsCubit = MyAdsCubit.get(context);
    return Container(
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
            "",
            double.parse(widget.propertyDetails.price ?? "0"),
            widget.propertyDetails.id ?? 1,
          ),
          hGap10,
          Text(
            widget.propertyDetails.name ?? "",
            style: CustomTextStyle.kTextStyleF12.copyWith(
              color: context.customColors.onSecondary,
            ),
          ),
          /*hGap10,
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "4.9",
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
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                MdiIcons.mapMarker,
                size: 14.sp,
              ),
              wGap5,
              Text(
                myAdsCubit.address,
                style: CustomTextStyle.kTextStyleF8.copyWith(
                  color: context.customColors.onPrimarySubtitle,
                ),
                softWrap: true,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),*/
        ],
      ),
    );
  }
}

Widget imageStack(BuildContext context, String image, double price, num adId) {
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
                  shortCurrencyFormat(S.of(context).iqd, S.of(context).iqd, "ar_IQ", price)),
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
      /*Positioned(
        top: 0,
        right: 0,
        child: Container(
          margin: const EdgeInsetsDirectional.all(Dimensions.m8),
          height: 25.r,
          width: 25.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.customColors.primaryColor,
          ),
          child: Icon(
            MdiIcons.shareVariant,
            size: 11.r,
            color: context.customColors.secondaryColor,
          ),
        ),
      ),
      Positioned(
        top: 0,
        left: 0,
        child: GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) {
                return BlocProvider(
                  create: (context) => di<MyAdsCubit>(),
                  child: updateAdDialog(context, adId),
                );
              },
            );
          },
          child: Container(
            margin: const EdgeInsetsDirectional.all(Dimensions.m8),
            height: 25.r,
            width: 25.r,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.lightGreenAccent,
            ),
            child: Icon(
              MdiIcons.pencilOutline,
              size: 11.r,
              color: context.customColors.primaryColor,
            ),
          ),
        ),
      )*/
    ],
  );
}
