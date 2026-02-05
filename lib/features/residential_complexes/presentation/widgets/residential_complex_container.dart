import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';
import '../../../main/home/presentation/manager/unit/unit_cubit.dart';
import '../../domain/entities/residential_complexes_entity.dart';

class ResidentialComplexContainer extends StatefulWidget {
  final ResidentialComplexesDetailsEntity residentialComplexDetails;

  const ResidentialComplexContainer({
    required this.residentialComplexDetails,
    super.key,
  });

  @override
  State<ResidentialComplexContainer> createState() =>
      _ResidentialComplexContainerState();
}

class _ResidentialComplexContainerState
    extends State<ResidentialComplexContainer> {
  Future<String>? addressFuture;

  @override
  void initState() {
    super.initState();
    fetchAddress();
  }

  void fetchAddress() {
    final location = widget.residentialComplexDetails.location;
    if (location != null) {
      final lat = double.tryParse(location.lat ?? "") ?? 0;
      final long = double.tryParse(location.long ?? "") ?? 0;
      if (lat != 0 && long != 0) {
        setState(() {
          addressFuture =
              UnitCubit.get(context).getAddressFromLatLng(lat, long);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          residentialComplexesDetailsPageRoute,
          arguments: ResidentialComplexesArgs(
            officeDetails: widget.residentialComplexDetails,
          ),
        );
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
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.all(
                            Radius.circular(
                              Dimensions.r25,
                            ),
                          ),
                          child: CachedNetworkImageWrapper(
                            imageUrl: (widget.residentialComplexDetails.image !=
                                        null &&
                                    widget.residentialComplexDetails.image!
                                        .isNotEmpty)
                                ? "${ApiConstants.imageUrl}${widget.residentialComplexDetails.image}"
                                : "",
                            height: context.queryHeight * 0.12,
                            width: context.queryWidth * 0.4,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                    hGap5,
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
                        isEnglish()
                            ? widget.residentialComplexDetails.nameEn ?? ""
                            : widget.residentialComplexDetails.nameAr ?? "",
                        style: CustomTextStyle.kTextStyleF15.copyWith(
                          color: context.customColors.onSecondary,
                          fontWeight: Dimensions.w700Bold,
                        ),
                      ),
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
              widget.residentialComplexDetails.createdAt != null
                  ? DateTime.tryParse(
                      widget.residentialComplexDetails.createdAt!)
                  : null,
              widget.residentialComplexDetails.id ?? 0,
              widget.residentialComplexDetails.whatsappNumber ?? "",
              isEnglish()
                  ? widget.residentialComplexDetails.nameEn ?? ""
                  : widget.residentialComplexDetails.nameAr ?? "",
              "0", // No price for complexes
              widget.residentialComplexDetails.publisherName ?? "",
              widget.residentialComplexDetails.location,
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
    String? ownerName,
    LocationEntity? location) {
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
        ownerName != null && ownerName.isNotEmpty
            ? Expanded(
                child: Column(
                  children: [
                    Icon(
                      Icons.person,
                      size: 20.sp,
                    ),
                    hGap5,
                    Text(
                      ownerName,
                      style: CustomTextStyle.kTextStyleF12,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              )
            : const SizedBox.shrink(),
        if (createdAt != null)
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
                  createdAt.stringFormat(
                    DateFormatType.timeAgo,
                  ),
                  textAlign: TextAlign.center,
                  style: CustomTextStyle.kTextStyleF12,
                ),
              ],
            ),
          ),
        if (location != null) ...[
          Builder(
            builder: (context) {
              final latVal = double.tryParse(location.lat ?? "") ?? 0;
              final longVal = double.tryParse(location.long ?? "") ?? 0;
              if (latVal != 0 && longVal != 0) {
                return GestureDetector(
                  onTap: () {
                    IntentUtils.openBrowserURL(
                        url:
                            "https://www.google.com/maps/search/?api=1&query=$latVal,$longVal");
                  },
                  child: Container(
                    padding: const EdgeInsetsDirectional.all(Dimensions.p8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          Dimensions.r12,
                        ),
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          MdiIcons.mapMarker,
                          size: 20.sp,
                        ),
                        hGap5,
                        Text(
                          S.of(context).location,
                          textAlign: TextAlign.center,
                          style: CustomTextStyle.kTextStyleF12,
                        ),
                      ],
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
        wGap10,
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
                  size: 20.sp,
                ),
                wGap10,
                Text(
                  S.of(context).whatsappChat,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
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
