import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/core.dart';

class GalleryWidget extends StatelessWidget {
  final List<ImageEntity> images;

  const GalleryWidget({
    required this.images,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final MultiImageProvider multiImageProvider = MultiImageProvider(
          images
              .map(
                (e) => CachedNetworkImageProvider(
                  "${ApiConstants.imageUrl}${e.path}",
                ),
              )
              .toList(),
        );

        showImageViewerPager(
          context,
          multiImageProvider,
        );
      },
      child: images.isNotEmpty
          ? Padding(
              padding: const EdgeInsetsDirectional.all(Dimensions.p10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (images.isNotEmpty)
                    galleryImageContainer(
                      context,
                      "${ApiConstants.imageUrl}${images.first.path}",
                    ),
                  if (images.length == 1) hGap10,
                  if (images.length == 1)
                    Container(
                      width: 60.r,
                      height: 60.r,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.all(
                          Radius.circular(Dimensions.r10),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "+0",
                          style: CustomTextStyle.kTextStyleF18.copyWith(
                            color: context.customColors.onPrimary,
                            fontWeight: Dimensions.w700Bold,
                          ),
                        ),
                      ),
                    ),
                  if (images.length >= 2) hGap10,
                  if (images.length >= 2)
                    galleryImageContainer(
                      context,
                      "${ApiConstants.imageUrl}${images[1].path}",
                    ),
                  if (images.length == 2) hGap10,
                  if (images.length == 2)
                    Container(
                      width: 60.r,
                      height: 60.r,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.all(
                          Radius.circular(Dimensions.r10),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "+0",
                          style: CustomTextStyle.kTextStyleF18.copyWith(
                            color: context.customColors.onPrimary,
                            fontWeight: Dimensions.w700Bold,
                          ),
                        ),
                      ),
                    ),
                  if (images.length >= 3) hGap10,
                  if (images.length >= 3)
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        galleryImageContainer(
                          context,
                          "${ApiConstants.imageUrl}${images[2].path}",
                        ),
                        Container(
                          width: 60.r,
                          height: 60.r,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.all(
                              Radius.circular(Dimensions.r10),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "+${images.length - 3}",
                              style: CustomTextStyle.kTextStyleF18.copyWith(
                                color: context.customColors.onPrimary,
                                fontWeight: Dimensions.w700Bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}

Widget galleryImageContainer(BuildContext context, String image) {
  return ClipRRect(
    borderRadius: BorderRadius.all(
      Radius.circular(
        Dimensions.r10,
      ),
    ),
    child: CachedNetworkImageWrapper(
      imageUrl: image, // Replace with your image URL
      width: 60.r,
      height: 60.r,
      fit: BoxFit.cover,
    ),
  );
}
