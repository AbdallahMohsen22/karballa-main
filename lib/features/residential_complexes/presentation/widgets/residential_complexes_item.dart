import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:karballa/core/core.dart';
import 'package:karballa/features/residential_complexes/domain/entities/residential_complexes_entity.dart';

class ResidentialComplexesItem extends StatelessWidget {
  final ResidentialComplexesDetailsEntity residentialComplexesDetailsEntity;
  const ResidentialComplexesItem({required this.residentialComplexesDetailsEntity, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          residentialComplexesDetailsPageRoute,arguments: ResidentialComplexesArgs(
          officeDetails: residentialComplexesDetailsEntity
        ),
        );
      },
      child: Padding(
        padding:  EdgeInsets.symmetric(vertical: 8.0.h, horizontal: 16.0.w),
        child: SizedBox(
          height: 200.h,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              ClipOval(
                child: CachedNetworkImageWrapper(
                  imageUrl:
                  "${ApiConstants.imageUrl}${residentialComplexesDetailsEntity.image ?? ""}",
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.only(
                   topLeft:  Radius.circular(
                     Dimensions.r20,
                   ),
                    topRight:  Radius.circular(
                      Dimensions.r20,
                    ),
                  ),
                ),
                child: Text(
                 isEnglish() ? residentialComplexesDetailsEntity.nameEn ?? "": residentialComplexesDetailsEntity.nameAr ?? "",
                  style: CustomTextStyle.kTextStyleF16,
                  textAlign: TextAlign.center,
                ),
              )
            ]
          ),
        ),
      ),
    );
  }
}
