import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:karballa/features/residential_complexes/domain/entities/residential_complexes_entity.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';

class ResidentialComplexesDetailsView extends StatelessWidget {
  final ResidentialComplexesDetailsEntity residentialComplexesDetailsEntity;

  const ResidentialComplexesDetailsView(
      {required this.residentialComplexesDetailsEntity, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(
              onTap: () => context.pop(null),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 40.r,
                              backgroundColor: Colors.grey.shade300,
                              backgroundImage: (residentialComplexesDetailsEntity
                                              .image !=
                                          null &&
                                      residentialComplexesDetailsEntity
                                          .image!.isNotEmpty)
                                  ? NetworkImage(
                                      "${ApiConstants.imageUrl}${residentialComplexesDetailsEntity.image}")
                                  : null,
                              onBackgroundImageError: (exception, stackTrace) {
                                debugPrint("IMAGE LOAD ERROR: $exception");
                              },
                              child: (residentialComplexesDetailsEntity.image ==
                                          null ||
                                      residentialComplexesDetailsEntity
                                          .image!.isEmpty)
                                  ? Icon(Icons.person,
                                      size: 40.r, color: Colors.grey)
                                  : null,
                            ),
                            SizedBox(height: 8.h),
                            Text(
                                isEnglish()
                                    ? residentialComplexesDetailsEntity.nameEn!
                                    : residentialComplexesDetailsEntity.nameAr!,
                                style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.bold)),
                            Text(
                              isEnglish()
                                  ? residentialComplexesDetailsEntity
                                      .shortDescriptionEn!
                                  : residentialComplexesDetailsEntity
                                      .shortDescriptionAr!,
                              style: TextStyle(
                                fontSize: 15.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 20.r,
                            backgroundColor: Colors.grey.shade300,
                            backgroundImage: (residentialComplexesDetailsEntity
                                            .publisherAvatar !=
                                        null &&
                                    residentialComplexesDetailsEntity
                                        .publisherAvatar!.isNotEmpty)
                                ? NetworkImage(
                                    "${ApiConstants.imageUrl}${residentialComplexesDetailsEntity.publisherAvatar}")
                                : null,
                            child: (residentialComplexesDetailsEntity
                                            .publisherAvatar ==
                                        null ||
                                    residentialComplexesDetailsEntity
                                        .publisherAvatar!.isEmpty)
                                ? Icon(Icons.person,
                                    size: 20.r, color: Colors.grey)
                                : null,
                          ),
                          SizedBox(width: 10.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  residentialComplexesDetailsEntity
                                          .publisherName ??
                                      '',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp)),
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: 16.h),
                      SizedBox(
                        height: 80.h,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: residentialComplexesDetailsEntity
                              .buildingImages!.length,
                          itemBuilder: (context, index) {
                            final imageUrl = residentialComplexesDetailsEntity
                                .buildingImages![index].image;
                            if (imageUrl == null || imageUrl.isEmpty) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4.0),
                                child: Container(
                                  width: 80.w,
                                  height: 80.h,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: Colors.grey.shade300,
                                  ),
                                  child: const Icon(Icons.broken_image,
                                      color: Colors.grey),
                                ),
                              );
                            }
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: CachedNetworkImageWrapper(
                                  imageUrl: "${ApiConstants.imageUrl}$imageUrl",
                                  width: 80.w,
                                  height: 80.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey.shade300),
                              onPressed: () {
                                IntentUtils.openBrowserURL(
                                    url:
                                        "https://wa.me/${residentialComplexesDetailsEntity.whatsappNumber}");
                              },
                              icon:
                                  Icon(MdiIcons.whatsapp, color: Colors.green),
                              label: Text(S.of(context).whatsapp,
                                  style: const TextStyle(color: Colors.black)),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),
                      if (residentialComplexesDetailsEntity.posts != null &&
                          residentialComplexesDetailsEntity.posts!.isNotEmpty)
                        ...List.generate(
                          residentialComplexesDetailsEntity.posts!.length,
                          (index) {
                            final post =
                                residentialComplexesDetailsEntity.posts![index];
                            final postImageUrl = post.image;

                            return Padding(
                              padding: EdgeInsets.all(8.0.sp),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (postImageUrl != null &&
                                      postImageUrl.isNotEmpty)
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: CachedNetworkImageWrapper(
                                        imageUrl:
                                            "${ApiConstants.imageUrl}$postImageUrl",
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  else
                                    Container(
                                      height: 200.h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: Colors.grey.shade300,
                                      ),
                                      child: Center(
                                        child: Icon(Icons.broken_image,
                                            color: Colors.grey, size: 50.r),
                                      ),
                                    ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    isEnglish()
                                        ? post.descriptionEn ?? ""
                                        : post.descriptionAr ?? "",
                                    style: CustomTextStyle.kTextStyleF14,
                                    textAlign: TextAlign.start,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
