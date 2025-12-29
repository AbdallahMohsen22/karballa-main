import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:karballa/features/my_ads/data/models/delete_my_ad_model.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:styled_text/styled_text.dart';
import 'package:toastification/toastification.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../../data/models/status_model.dart';
import '../../domain/entities/my_ads_entity.dart';
import '../manager/my_ads_cubit.dart';

class AdItem extends StatefulWidget {
  final MyAdDetailsEntity myAdDetails;

  const AdItem({
    required this.myAdDetails,
    super.key,
  });

  @override
  State<AdItem> createState() => _AdItemState();
}

class _AdItemState extends State<AdItem> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final myAdsCubit = MyAdsCubit.get(context);
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          unitDetailsPageRoute,
          arguments: UnitDetailsArgs(
            unitDetails: UnitDetailsEntity(
              id: widget.myAdDetails.id,
            ),
          ),
        );
      },
      child: Container(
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
            Padding(
              padding: const EdgeInsetsDirectional.all(Dimensions.p8),
              child: Column(
                children: [
                  imageStack(
                    context,
                    widget.myAdDetails.images!.isEmpty?"": widget.myAdDetails.images?.first.path ?? "",
                    double.parse(widget.myAdDetails.price ?? "0"),
                    widget.myAdDetails.id ?? 1,
                  ),
                  hGap10,
                  Text(
                    widget.myAdDetails.name ?? "",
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
                            ),*/
                  hGap10,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        MdiIcons.mapMarker,
                        size: 14.sp,
                      ),
                      wGap5,
                      ConstrainedBox(
                        constraints:
                            BoxConstraints(maxWidth: context.queryWidth / 3),
                        child: Text(
                          myAdsCubit.address,
                          style: CustomTextStyle.kTextStyleF8.copyWith(
                            color: context.customColors.onPrimarySubtitle,
                          ),
                          softWrap: true,
                          overflow: TextOverflow.visible,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
            _statusContainer(context, widget.myAdDetails.statusByAdmin ?? ""),
          ],
        ),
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
              text: S.of(context).pricePerMonth(shortCurrencyFormat(
                  S.of(context).iqd, S.of(context).iqd, "ar_IQ", price)),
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
      )
    ],
  );
}

Widget _statusContainer(BuildContext context, String status) {
  return Container(
    padding: const EdgeInsetsDirectional.all(Dimensions.p5),
    decoration: BoxDecoration(
      color: status == "pending"
          ? context.customColors.warningColor
          : status == "accepted"
              ? context.customColors.successColor
              : context.customColors.errorColor,
      borderRadius: BorderRadius.vertical(
        bottom: Radius.circular(
          Dimensions.r25,
        ),
      ),
    ),
    child: Center(
      child: Text(
        status == "pending"
            ? S.of(context).pending
            : status == "accepted"
                ? S.of(context).approved
                : S.of(context).rejected,
        style: CustomTextStyle.kTextStyleF15.copyWith(
          fontWeight: Dimensions.w700Bold,
          color: context.customColors.onPrimary,
        ),
      ),
    ),
  );
}

Widget updateAdDialog(BuildContext context, num adId) {
  return BlocConsumer<MyAdsCubit, MyAdsStates>(
    listener: (context, state) {
      final myAdsCubit = MyAdsCubit.get(context);
      state.maybeWhen(
        changeStatusSuccess: (state) {
          if (state.success == true) {
            context
              ..defaultSnackBar(
                title: S.of(context).success,
                description: state.message ?? "",
                type: ToastificationType.success,
              )
              ..pop(null);
            myAdsCubit.getMyAds();
          } else {
            context
              ..defaultSnackBar(
                title: S.of(context).error,
                description: state.message ?? "",
                type: ToastificationType.error,
              )
              ..pop(null);
          }
        },
        error: (failure) {
          context
            ..defaultSnackBar(
              title: S.of(context).error,
              description: failure.message,
              type: ToastificationType.error,
            )
            ..pop(null);
        },
        orElse: () {},
      );
    },
    builder: (context, state) {
      final myAdsCubit = MyAdsCubit.get(context);
      return AlertDialog(
        title: Text(S.of(context).updateAd),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomBtn(
              stream: Stream.value(true),
              condition: true,
              label: S.of(context).saled,
              onPressed: () {
                myAdsCubit.changeMyAdStatus(
                  StatusModel(
                    productId: adId,
                    method: "put",
                  ),
                );
              },
            ),
            hGap10,
            CustomBtn(
              stream: Stream.value(true),
              condition: true,
              label: S.of(context).deleteAd,
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => BlocProvider(
                    create: (context) => di<MyAdsCubit>(),
                    child: _buildDeleteReasonDialog(adId),
                  ),
                );
              },
            ),
          ],
        ),
      );
    },
  );
}

Widget _buildDeleteReasonDialog(num adId) {
  return BlocConsumer<MyAdsCubit, MyAdsStates>(
    listener: (context, state) {
      final myAdsCubit = MyAdsCubit.get(context);
      state.maybeWhen(
        deleteSuccess: (state) {
          if (state.success == true) {
            context
              ..defaultSnackBar(
                title: S.of(context).success,
                description: state.message ?? "",
                type: ToastificationType.success,
              )
              ..pop(null)
              ..pop(null);
            myAdsCubit.getMyAds();
          } else {
            context
              ..defaultSnackBar(
                title: S.of(context).error,
                description: state.message ?? "",
                type: ToastificationType.error,
              )
              ..pop(null)
              ..pop(null);
          }
        },
        error: (failure) {
          context
            ..defaultSnackBar(
              title: S.of(context).error,
              description: failure.message,
              type: ToastificationType.error,
            )
            ..pop(null)
            ..pop(null);
        },
        orElse: () {},
      );
    },
    builder: (context, state) {
      final myAdsCubit = MyAdsCubit.get(context);
      return AlertDialog(
        title: Text(S.of(context).whyDoYouWantToDeleteThisAd),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomBtn(
              stream: Stream.value(true),
              condition: true,
              label: S.of(context).sold,
              onPressed: () {
                myAdsCubit.deleteMyAd(
                  DeleteMyAdModel(
                    productId: adId,
                    reason: "Sold",
                  ),
                );
              },
            ),
            hGap10,
            CustomBtn(
              stream: Stream.value(true),
              condition: true,
              label: S.of(context).changedMyMind,
              onPressed: () {
                myAdsCubit.deleteMyAd(
                  DeleteMyAdModel(
                    productId: adId,
                    reason: "Changed My Mind",
                  ),
                );
              },
            ),
          ],
        ),
      );
    },
  );
}
