import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

import '../../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../../../main/home/domain/entities/engineering_offices_entity.dart';
import '../widgets/contact_info_row.dart';
import '../widgets/legal_division_info.dart';
import '../widgets/rating_column.dart';
import '../widgets/review_container.dart';

class LegalDivisionsDetailsView extends StatelessWidget {
  final OfficeDetailsEntity office;

  const LegalDivisionsDetailsView(
      { required this.office, super.key,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: Dimensions.p20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    hGap120,
                    Align(
                      child: LegalDivisionInfo(
                        legalDivisionImage:
                            "${ApiConstants.imageUrl}${office.logo ??  ""}",
                        legalDivisionName: office.name  ?? "",
                        legalDivisionLocation:
                            office.address ?? "",
                      ),
                    ),
                    hGap20,
                    ContactInfoRow(
                      phone: office.phone ?? "",
                      whatsapp: office.whatsapp ?? "",
                    ),
                    hGap20,
                    Text(
                      S.of(context).breif,
                      style: CustomTextStyle.kTextStyleF16,
                    ),
                    hGap20,
                    Html(data: office.description ?? "",),
                    hGap20,
                    office.reviews!.isNotEmpty
                        ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          S.of(context).ratings,
                          style: CustomTextStyle.kTextStyleF18.copyWith(
                            fontWeight: Dimensions.w700Bold,
                          ),
                        ),
                        hGap10,
                        RatingColumn(
                          reviews: office.reviews  ?? [],
                          ratingsAvg: office.reviewsAvgRating  ?? "",
                          reviewableId: office.id  ?? 1,
                          type: "office" ,

                        ),
                      ],
                    )
                        : ReviewContainer(reviewableId: office.id ?? 1),

                  ],
                ),
              ),
            ),
            CustomAppBar(
              onTap: () => context.pop(null),
            ),
          ],
        ),
      ),
    );
  }
}
