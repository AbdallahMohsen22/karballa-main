import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../generated/l10n.dart';
import '../../../../core/core.dart';
import '../../../../gen/assets.gen.dart';
import '../manager/create_ad_cubit.dart';

class CreateAdThirdView extends StatefulWidget {
  const CreateAdThirdView({super.key});

  @override
  State<CreateAdThirdView> createState() => _CreateAdThirdViewState();
}

class _CreateAdThirdViewState extends State<CreateAdThirdView> {
  @override
  Widget build(BuildContext context) {
    final createAdCubit = CreateAdCubit.get(context);
    return Padding(
        padding: const EdgeInsetsDirectional.only(bottom: Dimensions.p10),
        child: Column(children: [
          ValueListenableBuilder(
              valueListenable: createAdCubit.imagesNotifier,
              builder: (context, value, child) {
                return value.isNotEmpty
                    ? YellowIconContainer(
                        icon: AppImages.svgs.image.path,
                        child: SizedBox(
                          height: context.queryHeight * 0.15,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: value.length +
                                1, // Additional item for the "plus" icon
                            itemBuilder: (context, index) {
                              if (index == value.length) {
                                // Render the "plus" icon for adding more images
                                return GestureDetector(
                                  onTap: () {
                                    createAdCubit
                                        .pickImages(); // Replace with your method to pick images
                                  },
                                  child: Container(
                                    height: context.queryHeight * 0.15,
                                    width: context.queryWidth * 0.3,
                                    decoration: BoxDecoration(
                                      color: context
                                          .customColors.primaryColor.shade100,
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(Dimensions.r25),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        S.of(context).addImages,
                                        style: CustomTextStyle.kTextStyleF16,
                                      ),
                                    ),
                                  ),
                                );
                              } else {
                                // Render the image item
                                return Stack(
                                  alignment: isEnglish()
                                      ? Alignment.centerLeft
                                      : Alignment.centerRight,
                                  children: [
                                    Container(
                                      padding: const EdgeInsetsDirectional.all(
                                          Dimensions.p5),
                                      width: context.queryWidth * 0.3,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(Dimensions.r25),
                                        ),
                                        child: Image.file(
                                          File(value[index].path),
                                          height: context.queryHeight * 0.15,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 0,
                                      child: Container(
                                        height: 30.r,
                                        width: 30.r,
                                        decoration: const BoxDecoration(
                                          color: Colors.lightGreenAccent,
                                          shape: BoxShape.circle,
                                        ),
                                        child: IconButton(
                                          icon: Icon(
                                            Icons.close,
                                            size: 12.r,
                                            color: Colors.white,
                                          ),
                                          onPressed: () {
                                            final updated = List<XFile>.from(
                                                createAdCubit
                                                    .imagesNotifier.value)
                                              ..removeAt(index);
                                            createAdCubit.imagesNotifier.value =
                                                updated;
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }
                            },
                          ),
                        ),
                      )
                    : YellowIconContainer(
                        icon: AppImages.svgs.image.path,
                        child: GestureDetector(
                          onTap: () {
                            createAdCubit
                                .pickImages(); // Replace with your method to pick images
                          },
                          child: Container(
                            height: context.queryHeight * 0.15,
                            width: context.queryWidth * 0.3,
                            decoration: BoxDecoration(
                              color: context.customColors.primaryColor.shade100,
                              borderRadius: BorderRadius.all(
                                Radius.circular(
                                  Dimensions.r25,
                                ),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                S.of(context).addImages,
                                style: CustomTextStyle.kTextStyleF16,
                              ),
                            ),
                          ),
                        ),
                      );
              }),
          hGap10,
          // VIDEOS SECTION (NEW)
          // VIDEOS SECTION (NEW)
          ValueListenableBuilder<bool>(
            valueListenable: createAdCubit.isVideoFromDeviceNotifier,
            builder: (context, isFromDevice, _) {
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            createAdCubit.isVideoFromDeviceNotifier.value =
                                true;
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: isFromDevice
                                  ? context.customColors.secondaryColor
                                  : context.customColors.primaryColor.shade200,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              isEnglish() ? "Device" : "الجهاز",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isFromDevice
                                    ? context.customColors.onAccent
                                    : context.customColors.onPrimaryDark,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            createAdCubit.isVideoFromDeviceNotifier.value =
                                false;
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: !isFromDevice
                                  ? context.customColors.secondaryColor
                                  : context.customColors.primaryColor.shade200,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              S.of(context).youtube,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: !isFromDevice
                                    ? context.customColors.onAccent
                                    : context.customColors.onPrimaryDark,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  if (isFromDevice)
                    ValueListenableBuilder<XFile?>(
                      valueListenable: createAdCubit.videosNotifier,
                      builder: (context, video, _) {
                        return ValueListenableBuilder<Uint8List?>(
                          valueListenable: createAdCubit.thumbnailsNotifier,
                          builder: (context, thumbnail, _) {
                            return video != null
                                ? YellowIconContainer(
                                    icon: AppImages.svgs.video.path,
                                    child: GestureDetector(
                                      onTap: () => context.pushNamed(
                                          videoPlayerPageRoute,
                                          arguments: VideoPlayerArgs(
                                              videoUrl: video.path)),
                                      child: SizedBox(
                                        height: context.queryHeight * 0.15,
                                        width: context.queryWidth * 0.3,
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      Dimensions.r25),
                                              child: thumbnail != null
                                                  ? Image.memory(
                                                      thumbnail,
                                                      fit: BoxFit.cover,
                                                      width: double.infinity,
                                                      height: double.infinity,
                                                    )
                                                  : Container(
                                                      color: Colors.grey[300],
                                                      child: const Center(
                                                        child:
                                                            CircularProgressIndicator(),
                                                      ),
                                                    ),
                                            ),
                                            const Icon(
                                              Icons.play_circle_fill,
                                              color: Colors.white,
                                              size: 40,
                                            ),
                                            Positioned(
                                              top: 5,
                                              right: 5,
                                              child: Container(
                                                height: 30.r,
                                                width: 30.r,
                                                decoration: const BoxDecoration(
                                                  color: Colors.redAccent,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: IconButton(
                                                  icon: Icon(
                                                    Icons.close,
                                                    size: 12.r,
                                                    color: Colors.white,
                                                  ),
                                                  onPressed: () {
                                                    createAdCubit
                                                      ..video = null
                                                      ..videoThumbnails = null
                                                      ..videosNotifier.value =
                                                          null
                                                      ..thumbnailsNotifier
                                                          .value = null;
                                                  },
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                : YellowIconContainer(
                                    icon: AppImages.svgs.video.path,
                                    child: GestureDetector(
                                      onTap: () {
                                        createAdCubit.pickVideo();
                                      },
                                      child: Container(
                                        height: context.queryHeight * 0.15,
                                        width: context.queryWidth * 0.3,
                                        decoration: BoxDecoration(
                                          color: context.customColors
                                              .primaryColor.shade100,
                                          borderRadius: BorderRadius.circular(
                                              Dimensions.r25),
                                        ),
                                        child: Center(
                                          child: Text(
                                            S.of(context).addVideo,
                                            style:
                                                CustomTextStyle.kTextStyleF16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                          },
                        );
                      },
                    )
                  else
                    CustomFormField(
                      stream: createAdCubit.youtubeUrlStream,
                      label: S.of(context).enterYoutubeLinkHere,
                      hint: "مثل:   https://www.youtube.com/watch?v=dQw4w9WgXcQ",
                      onChanged: (value) {
                        createAdCubit.youtubeUrlCtrl.add(value);
                      },
                      maxLines: 1,
                    ),
                ],
              );
            },
          )
        ]));
  }
}
