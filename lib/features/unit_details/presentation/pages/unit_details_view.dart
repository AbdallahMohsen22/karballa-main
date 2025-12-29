import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:karballa/features/unit_details/presentation/manager/product_details_cubit.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:toastification/toastification.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../../../my_ads/data/models/delete_my_ad_model.dart';
import '../../../my_ads/data/models/status_model.dart';
import '../../../my_ads/presentation/manager/my_ads_cubit.dart';
import '../widgets/company_container.dart';
import '../widgets/gellery_widget.dart';
import '../widgets/icon_container.dart';
import '../widgets/image_container.dart';
import '../widgets/like_share_row.dart';
import '../widgets/location_container.dart';
import '../widgets/name_price_row.dart';
import '../widgets/rating_column.dart';
import '../widgets/review_container.dart';
import '../widgets/type_rate_row.dart';
import '../widgets/video_container.dart';

class UnitDetailsView extends StatefulWidget {
  final UnitDetailsEntity unitDetails;

  const UnitDetailsView({
    required this.unitDetails,
    super.key,
  });

  @override
  State<UnitDetailsView> createState() => _UnitDetailsViewState();
}

class _UnitDetailsViewState extends State<UnitDetailsView> {
  num userId = 0;

  @override
  void initState() {
    super.initState();
    _updateUserId();
  }

  Future<void> _updateUserId() async {
    final id = await CacheHelper.getSecuredString("userId");
    userId = num.parse(id ?? "0");
  }

  @override
  Widget build(BuildContext context) {
    final myAdsCubit = MyAdsCubit.get(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(Dimensions.p16),
          child: SingleChildScrollView(
            child: BlocBuilder<ProductDetailsCubit, ProductDetailsStates>(
              buildWhen: (previous, current) => current is Success,
              builder: (context, state) {
                return state.maybeWhen(
                  initial: () {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        hGap45,
                        Stack(
                          children: [
                            ImageContainer(
                                image: widget.unitDetails.images?.first ??
                                    const ImageEntity(
                                        id: 0, productId: 1, path: "")),
                            Positioned(
                              top: 0,
                              left: 0,
                              child: Padding(
                                padding: const EdgeInsets.all(Dimensions.p30),
                                child: LikeShareRow(
                                  productId: widget.unitDetails.id ?? 1,
                                  isFavorite:
                                      widget.unitDetails.isFavorite ?? false,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () => context.pop(null),
                                child: IconContainer(
                                  icon: MdiIcons.chevronRight,
                                  iconColor:
                                      context.customColors.secondaryColor,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: TypeRateRow(
                                avgRating:
                                    widget.unitDetails.reviewsAvgRating ?? "0",
                                category: widget.unitDetails.category!,
                              ),
                            ),
                            widget.unitDetails.images!.isNotEmpty
                                ? Positioned(
                                    bottom: 0,
                                    left: 0,
                                    child: GalleryWidget(
                                      images: widget.unitDetails.images ?? [],
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ],
                        ),
                        hGap20,
                        NamePriceRow(
                          name: widget.unitDetails.name ?? "",
                          price: double.parse(widget.unitDetails.price ?? "0"),
                        ),
                        hGap10,
                        const Divider(),
                        hGap10,
                        CompanyContainer(owner: widget.unitDetails.owner!),
                        hGap20,
                        Text(
                          S.of(context).locationAndUtilities,
                          style: CustomTextStyle.kTextStyleF18.copyWith(
                            color: context.customColors.onSecondary,
                            fontWeight: Dimensions.w700Bold,
                          ),
                        ),
                        hGap20,
                        LocationContainer(
                          location: widget.unitDetails.location!,
                        ),
                        hGap20,
                        widget.unitDetails.reviews!.isNotEmpty
                            ? Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    S.of(context).evaluations,
                                    style:
                                        CustomTextStyle.kTextStyleF18.copyWith(
                                      color: context.customColors.onSecondary,
                                      fontWeight: Dimensions.w700Bold,
                                    ),
                                  ),
                                  hGap20,
                                  RatingColumn(
                                    reviews: widget.unitDetails.reviews ?? [],
                                    avgRating:
                                        widget.unitDetails.reviewsAvgRating ??
                                            "0",
                                    reviewableId: widget.unitDetails.id ?? 0,
                                  ),
                                ],
                              )
                            : ReviewContainer(
                                reviewableId: widget.unitDetails.id ?? 0),
                        hGap20,
                        GestureDetector(
                          onTap: () => IntentUtils.makePhoneCall(
                              widget.unitDetails.owner!.phone ?? ""),
                          child: Container(
                            padding:
                                const EdgeInsetsDirectional.all(Dimensions.p16),
                            decoration: BoxDecoration(
                              color: context.customColors.secondaryColor,
                              borderRadius: BorderRadius.all(
                                Radius.circular(
                                  Dimensions.r20,
                                ),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                S.of(context).callNow,
                                style: CustomTextStyle.kTextStyleF15.copyWith(
                                  color: context.customColors.onPrimary,
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    );
                  },
                  loading: () => const StateLoadingWidget(),
                  success: (state) {
                    final unitDetails = state.data!;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        hGap45,
                        Stack(
                          children: [
                            _buildImageContainer(
                              unitDetails.images,
                              unitDetails.videoUrl,
                              unitDetails.id ?? 1,
                            ),
                            Positioned(
                              top: 0,
                              left: 0,
                              child: Padding(
                                padding: const EdgeInsets.all(Dimensions.p30),
                                child: LikeShareRow(
                                  productId: unitDetails.id ?? 1,
                                  isFavorite: unitDetails.isFavorite ?? false,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () => context.pushNamed(homePageRoute),
                                child: IconContainer(
                                  icon: MdiIcons.chevronRight,
                                  iconColor:
                                      context.customColors.secondaryColor,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: TypeRateRow(
                                avgRating: unitDetails.reviewsAvgRating ?? "0",
                                category: unitDetails.category!,
                              ),
                            ),
                            unitDetails.images!.isNotEmpty
                                ? Positioned(
                                    bottom: 0,
                                    left: 0,
                                    child: GalleryWidget(
                                      images: unitDetails.images ?? [],
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ],
                        ),
                        unitDetails.deletionLog == null
                            ? const SizedBox.shrink()
                            : Container(
                          padding:
                          const EdgeInsetsDirectional.all(Dimensions.p16),
                          decoration: BoxDecoration(
                            color: AppColors.errorContainerColor,
                            borderRadius: BorderRadius.all(
                              Radius.circular(
                                Dimensions.r20,
                              ),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              (unitDetails.deletionLog?.reason != null && unitDetails.deletionLog?.reason == "Sold") ?
                              S.of(context).sold : S.of(context).rented,
                              style: CustomTextStyle.kTextStyleF15.copyWith(
                                color: context.customColors.errorColor,
                              ),
                            ),
                          ),
                        ),
                        hGap20,
                        NamePriceRow(
                          name: unitDetails.name ?? "",
                          price: double.parse(unitDetails.price ?? "0"),
                        ),
                        hGap10,
                        const Divider(),
                        hGap10,
                        CompanyContainer(owner: unitDetails.owner!),
                        // hGap20,
                        // Text(
                        //   S.of(context).locationAndUtilities,
                        //   style: CustomTextStyle.kTextStyleF18.copyWith(
                        //     color: context.customColors.onSecondary,
                        //     fontWeight: Dimensions.w700Bold,
                        //   ),
                        // ),
                        // hGap20,
                        // unitDetails.location==null?const SizedBox.shrink():LocationContainer(
                        //   location: unitDetails.location!,
                        // ),
                        // hGap20,
                        // unitDetails.reviews!.isNotEmpty
                        //     ? Column(
                        //         mainAxisSize: MainAxisSize.min,
                        //         children: [
                        //           Text(
                        //             S.of(context).evaluations,
                        //             style:
                        //                 CustomTextStyle.kTextStyleF18.copyWith(
                        //               color: context.customColors.onSecondary,
                        //               fontWeight: Dimensions.w700Bold,
                        //             ),
                        //           ),
                        //           hGap20,
                        //           RatingColumn(
                        //             reviews: unitDetails.reviews ?? [],
                        //             avgRating:
                        //                 unitDetails.reviewsAvgRating ?? "0",
                        //             reviewableId: unitDetails.id ?? 0,
                        //           ),
                        //         ],
                        //       )
                        //     : ReviewContainer(
                        //         reviewableId: unitDetails.id ?? 0),
                        hGap20,
                        GestureDetector(
                          onTap: () {
                            final String phoneNumber = unitDetails.phone ??
                                "+0123456789"; // Replace with actual phone number
                            final String message = S
                                .of(context)
                                .whatsappMessage(unitDetails.description ?? "",
                                    unitDetails.price ?? "0", unitDetails.id!);
                            final String encodedMessage =
                                Uri.encodeComponent(message);

                            IntentUtils.openBrowserURL(
                                url:
                                    "https://wa.me/$phoneNumber?text=$encodedMessage");
                          },
                          child: Container(
                            padding:
                                const EdgeInsetsDirectional.all(Dimensions.p16),
                            decoration: BoxDecoration(
                              color: context.customColors.secondaryColor,
                              borderRadius: BorderRadius.all(
                                Radius.circular(
                                  Dimensions.r20,
                                ),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                S.of(context).callNowOnWhatsapp,
                                style: CustomTextStyle.kTextStyleF15.copyWith(
                                  color: context.customColors.onAccent,
                                ),
                              ),
                            ),
                          ),
                        ),
                        unitDetails.ownerId == userId
                            ? hGap10
                            : const SizedBox.shrink(),
                        unitDetails.ownerId == userId
                                ? BlocListener<MyAdsCubit, MyAdsStates>(
                                    listener: (context, state) {
                                      final myAdsCubit =
                                          MyAdsCubit.get(context);
                                      state.maybeWhen(
                                        changeStatusSuccess: (state) {
                                          if (state.success == true) {
                                            context
                                              ..defaultSnackBar(
                                                title: S.of(context).success,
                                                description:
                                                    state.message ?? "",
                                                type:
                                                    ToastificationType.success,
                                              )
                                              ..pop(null);
                                            myAdsCubit.getMyAds();
                                          } else {
                                            context
                                              ..defaultSnackBar(
                                                title: S.of(context).error,
                                                description:
                                                    state.message ?? "",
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
                                    child: Row(children: [
                                      Expanded(
                                        child: CustomBtn(
                                          stream: Stream.value(true),
                                          condition: true,
                                          label: S.of(context).saled,
                                          onPressed: () {
                                            myAdsCubit.changeMyAdStatus(
                                              StatusModel(
                                                productId: unitDetails.id,
                                                method: "put",
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      hGap10,
                                      Expanded(
                                        child: CustomBtn(
                                          stream: Stream.value(true),
                                          condition: true,
                                          label: S.of(context).deleteAd,
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder: (context) =>
                                                  BlocProvider(
                                                create: (context) =>
                                                    di<MyAdsCubit>(),
                                                child: _buildDeleteReasonDialog(
                                                    unitDetails.id!),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ]
                                        /*children: [
                                  Expanded(
                                    child: CustomBtn(
                                      stream: Stream.value(true),
                                      condition: true,
                                      label: S.of(context).sold,
                                      onPressed: () {
                                        myAdsCubit.deleteMyAd(
                                          DeleteMyAdModel(
                                            productId: unitDetails.id,
                                            reason: "Sold",
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  hGap10,
                                  Expanded(
                                    child: CustomBtn(
                                      stream: Stream.value(true),
                                      condition: true,
                                      label: S.of(context).changedMyMind,
                                      onPressed: () {
                                        myAdsCubit.deleteMyAd(
                                          DeleteMyAdModel(
                                            productId: unitDetails.id,
                                            reason: "Changed My Mind",
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],*/
                                        ),
                                  )
                                : const SizedBox.shrink()
                      ],
                    );
                  },
                  error: (failure) => StateErrorWidget(failure: failure),
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildImageContainer(List<ImageEntity>? images, String? videoUrl, num unitId) {
  return videoUrl != null && videoUrl.isNotEmpty
      ? VideoContainer(
          videoUrl: "${ApiConstants.imageUrl}$videoUrl",
        ) :
    ImageContainer(
    image: images!.isNotEmpty
        ? images.first
        : ImageEntity(
            id: 0,
            productId: unitId,
            path: "",
          ),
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
