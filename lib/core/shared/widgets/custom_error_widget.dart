import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconify_flutter_plus/iconify_flutter_plus.dart';
import 'package:iconify_flutter_plus/icons/mdi.dart';

// import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../generated/l10n.dart';
import '../../core.dart';


class CustomErrorWidget extends StatelessWidget {
  final FlutterErrorDetails error;

  const CustomErrorWidget({
    required this.error, super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.current.ErrorWidgets_errorOccurred),
        centerTitle: true,
      ),
      body: Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           Iconify(
            Mdi.alert_box,
           color: context.customColors.errorColor,
          size: 80.sp,
           ),
            /* Icon(
              MdiIcons.alertBox,
              color: context.customColors.errorColor,
              size: 80.sp,
            ), */
            hGap15,
            Text(
              S.current.ErrorWidgets_errorOccurred,
              style: TextStyle(
                fontSize: Dimensions.f24,
                fontWeight: FontWeight.bold,
              ),
            ),
            hGap10,
            Text(
              "${S.current.ErrorWidgets_errorSummary}:",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: Dimensions.f16,
                fontWeight: FontWeight.bold,
                color: context.customColors.errorColor,
              ),
            ),
            Text(
              error.summary.toDescription(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: Dimensions.f16,
              ),
            ),
            hGap10,
            Text(
              "${S.current.ErrorWidgets_errorContext}:",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: Dimensions.f16,
                fontWeight: FontWeight.bold,
                color: context.customColors.errorColor,
              ),
            ),
            Text(
              error.context.toString(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: Dimensions.f16,
              ),
            ),
            hGap10,
            Text(
              "${S.current.ErrorWidgets_exception}:",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: Dimensions.f16,
                fontWeight: FontWeight.bold,
                color: context.customColors.errorColor,
              ),
            ),
            Text(
              error.exceptionAsString(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: Dimensions.f16,
              ),
            ),
          ],
        ),
      ),
    ),
    );  }
}

class ErrorWidgetClass extends StatelessWidget {
  final FlutterErrorDetails errorDetails;

  const ErrorWidgetClass({
    required this.errorDetails, super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomErrorWidget(
      error: errorDetails,
    );
  }
}
