import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:karballa/features/residential_complexes/domain/entities/residential_complexes_entity.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../../../unit_details/presentation/widgets/company_container.dart';
import '../../../unit_details/presentation/widgets/gellery_widget.dart';
import '../../../unit_details/presentation/widgets/icon_container.dart';
import '../../../unit_details/presentation/widgets/image_container.dart';
import '../../../unit_details/presentation/widgets/location_container.dart';

class ResidentialComplexesDetailsView extends StatelessWidget {
  final ResidentialComplexesDetailsEntity residentialComplexesDetailsEntity;

  const ResidentialComplexesDetailsView(
      {required this.residentialComplexesDetailsEntity, super.key});

  @override
  Widget build(BuildContext context) {
    // Map building images to ImageEntity to reuse GalleryWidget
    final List<ImageEntity> mappedImages =
        residentialComplexesDetailsEntity.buildingImages
                ?.map((e) => ImageEntity(
                      id: e.id,
                      path: e.image,
                      productId: e.residentialComplexId,
                    ))
                .toList() ??
            [];

    // If main image is available, add it to the list if not already there
    if (residentialComplexesDetailsEntity.image != null &&
        mappedImages.isEmpty) {
      mappedImages.insert(
          0,
          ImageEntity(
              id: 0,
              path: residentialComplexesDetailsEntity.image,
              productId: residentialComplexesDetailsEntity.id));
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(Dimensions.p16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                hGap45,
                Stack(
                  children: [
                    _buildTopMediaContainer(residentialComplexesDetailsEntity),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () => context.pop(null),
                        child: IconContainer(
                          icon: MdiIcons.chevronRight,
                          iconColor: context.customColors.secondaryColor,
                        ),
                      ),
                    ),
                    if (mappedImages.isNotEmpty)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        child: GalleryWidget(
                          images: mappedImages,
                        ),
                      ),
                  ],
                ),
                hGap20,
                Text(
                  isEnglish()
                      ? residentialComplexesDetailsEntity.nameEn!
                      : residentialComplexesDetailsEntity.nameAr!,
                  style: CustomTextStyle.kTextStyleF25.copyWith(
                    color: context.customColors.onSecondary,
                  ),
                ),
                if (residentialComplexesDetailsEntity.shortDescriptionAr !=
                        null ||
                    residentialComplexesDetailsEntity.shortDescriptionEn !=
                        null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      isEnglish()
                          ? residentialComplexesDetailsEntity
                                  .shortDescriptionEn ??
                              ""
                          : residentialComplexesDetailsEntity
                                  .shortDescriptionAr ??
                              "",
                      style: CustomTextStyle.kTextStyleF15.copyWith(
                        color: context.customColors.onSecondary
                            .withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                hGap10,
                const Divider(),
                hGap10,
                // Using CompanyContainer for publisher info
                CompanyContainer(
                    owner: OwnerEntity(
                  firstName: residentialComplexesDetailsEntity.publisherName,
                  lastName: "",
                  phone: residentialComplexesDetailsEntity.whatsappNumber,
                  officeName: residentialComplexesDetailsEntity.publisherName,
                  role: "Publisher",
                  image: residentialComplexesDetailsEntity.publisherAvatar,
                )),
                hGap20,
                if (residentialComplexesDetailsEntity.descriptionAr != null ||
                    residentialComplexesDetailsEntity.descriptionEn != null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).propertyDescription,
                        style: CustomTextStyle.kTextStyleF18.copyWith(
                          color: context.customColors.onSecondary,
                          fontWeight: Dimensions.w700Bold,
                        ),
                      ),
                      hGap10,
                      Html(
                        data: isEnglish()
                            ? residentialComplexesDetailsEntity.descriptionEn ??
                                ""
                            : residentialComplexesDetailsEntity.descriptionAr ??
                                "",
                      ),
                      hGap20,
                    ],
                  ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        S.of(context).locationAndUtilities,
                        style: CustomTextStyle.kTextStyleF18.copyWith(
                          color: context.customColors.onSecondary,
                          fontWeight: Dimensions.w700Bold,
                        ),
                      ),
                    ),
                    if (residentialComplexesDetailsEntity.location != null) ...[
                      Builder(
                        builder: (context) {
                          final lat = double.tryParse(
                                  residentialComplexesDetailsEntity
                                          .location!.lat ??
                                      "") ??
                              0;
                          final long = double.tryParse(
                                  residentialComplexesDetailsEntity
                                          .location!.long ??
                                      "") ??
                              0;
                          if (lat != 0 && long != 0) {
                            return GestureDetector(
                              onTap: () {
                                IntentUtils.openBrowserURL(
                                    url:
                                        "https://www.google.com/maps/search/?api=1&query=$lat,$long");
                              },
                              child: Container(
                                padding: const EdgeInsetsDirectional.symmetric(
                                  horizontal: Dimensions.p12,
                                  vertical: Dimensions.p8,
                                ),
                                decoration: BoxDecoration(
                                  color: context.customColors.primaryColor,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(
                                      Dimensions.r12,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      MdiIcons.mapMarker,
                                      color: context.customColors.onPrimary,
                                      size: 18.sp,
                                    ),
                                    wGap5,
                                    Text(
                                      isEnglish()
                                          ? "Show on Maps"
                                          : "عرض على الخريطة",
                                      style: CustomTextStyle.kTextStyleF12
                                          .copyWith(
                                        color: context.customColors.onPrimary,
                                        fontWeight: Dimensions.w700Bold,
                                      ),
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
                  ],
                ),
                hGap20,
                if (residentialComplexesDetailsEntity.location != null) ...[
                  Builder(
                    builder: (context) {
                      final lat = double.tryParse(
                              residentialComplexesDetailsEntity.location!.lat ??
                                  "") ??
                          0;
                      final long = double.tryParse(
                              residentialComplexesDetailsEntity
                                      .location!.long ??
                                  "") ??
                          0;
                      if (lat != 0 && long != 0) {
                        return LocationContainer(
                          location: residentialComplexesDetailsEntity.location!,
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ],
                hGap20,
                // WhatsApp Action Button
                GestureDetector(
                  onTap: () {
                    final String phoneNumber =
                        residentialComplexesDetailsEntity.whatsappNumber ?? "";
                    final String description = isEnglish()
                        ? residentialComplexesDetailsEntity.nameEn ?? ""
                        : residentialComplexesDetailsEntity.nameAr ?? "";
                    final String message = S.of(context).whatsappMessage(
                          description,
                          "0",
                          residentialComplexesDetailsEntity.id!,
                        );
                    final String encodedMessage = Uri.encodeComponent(message);

                    IntentUtils.openBrowserURL(
                        url: "https://wa.me/$phoneNumber?text=$encodedMessage");
                  },
                  child: Container(
                    padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF25D366),
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          Dimensions.r20,
                        ),
                      ),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(MdiIcons.whatsapp, color: Colors.black),
                          wGap10,
                          Text(
                            S.of(context).whatsappChat,
                            style: CustomTextStyle.kTextStyleF15.copyWith(
                              color: Colors.black,
                              fontWeight: Dimensions.w700Bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                hGap20,
                // Posts section
                if (residentialComplexesDetailsEntity.posts != null &&
                    residentialComplexesDetailsEntity.posts!.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).breif,
                        style: CustomTextStyle.kTextStyleF18.copyWith(
                          color: context.customColors.onSecondary,
                          fontWeight: Dimensions.w700Bold,
                        ),
                      ),
                      hGap10,
                      ...residentialComplexesDetailsEntity.posts!
                          .map((post) => Padding(
                                padding: const EdgeInsets.only(bottom: 20.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (post.image != null &&
                                        post.image!.isNotEmpty)
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: CachedNetworkImageWrapper(
                                          imageUrl:
                                              "${ApiConstants.imageUrl}${post.image}",
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                        ),
                                      ),
                                    hGap10,
                                    Text(
                                      isEnglish()
                                          ? post.descriptionEn ?? ""
                                          : post.descriptionAr ?? "",
                                      style: CustomTextStyle.kTextStyleF14,
                                    ),
                                    hGap5,
                                    Text(
                                      post.createdAt ?? "",
                                      style: CustomTextStyle.kTextStyleF10
                                          .copyWith(color: Colors.grey),
                                    ),
                                  ],
                                ),
                              )),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopMediaContainer(ResidentialComplexesDetailsEntity entity) {
    // Video is disabled for now due to playback issues
    /*if (entity.videoUrl != null && entity.videoUrl!.isNotEmpty) {
      final String videoPath = entity.videoUrl!;
      final String videoUrl = videoPath.startsWith("http")
          ? videoPath
          : "${ApiConstants.imageUrl.replaceAll(RegExp(r'/$'), '')}/${videoPath.replaceAll(RegExp(r'^/'), '')}";
      return VideoContainer(
        videoUrl: videoUrl,
      );
    } else {*/
    return ImageContainer(
      image: ImageEntity(
        id: 0,
        productId: entity.id,
        path: entity.image ?? "",
      ),
    );
    //}
  }
}
