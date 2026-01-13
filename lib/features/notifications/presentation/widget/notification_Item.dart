import 'package:flutter/material.dart';
import 'package:karballa/core/core.dart';

import '../../../../gen/assets.gen.dart';
import '../../domain/entity/notifications_entity.dart';

class NotificationItem extends StatelessWidget {
  final NotificationDataEntity notification;
  const NotificationItem({
    required this.notification,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (notification.productId != null) {
          context.pushNamed(
            unitDetailsPageRoute,
            arguments: UnitDetailsArgs(
              unitDetails: UnitDetailsEntity(
                id: notification.productId!,
              ),
            ),
          );
        }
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
        child: Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.all(
                  Radius.circular(
                    Dimensions.r25,
                  ),
                ),
                child: Image.asset(
                  AppImages.images.appIconAndroid.path,
                  height: context.queryHeight * 0.1,
                  width: context.queryWidth * 0.2,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            wGap10,
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.subject ?? "",
                    style: CustomTextStyle.kTextStyleF18,
                  ),
                  Text(
                    notification.message ?? "",
                    style: CustomTextStyle.kTextStyleF14,
                  ),
                  Text(
                    notification.createdAt?.stringFormat(DateFormatType.fullDayMonthYearDateTime) ?? "",
                    style: CustomTextStyle.kTextStyleF12.copyWith(
                      color: context.customColors.onPrimarySubtitle,
                    ),
                  textAlign: TextAlign.end,
                  ),

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
