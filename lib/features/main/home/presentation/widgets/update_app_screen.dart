import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:app_version_update/data/models/app_version_result.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../generated/l10n.dart';


class UpdateAppScreen extends StatelessWidget {
  final AppVersionResult result;
  const UpdateAppScreen({required this.result, super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: AlertDialog(
          backgroundColor: Colors.grey[200],
          title:  Text(
            S.of(context).newVersionUpdate,
            style:CustomTextStyle.kTextStyleF20,
          ),
          content: Text(
            S.of(context).updateYourAppToTheLatestVersionToContinueUsing,
            style:CustomTextStyle.kTextStyleF14,
          ),
          actions: [

            TextButton(
              style:  ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(AppColors.secondaryDarkBlue),),
              onPressed: () async {
                await launchUrl(
                  Uri.parse(
                    result.storeUrl!,
                  ),
                  mode: LaunchMode.externalApplication,
                );
              },
              child:  Text(
                S.of(context).update,
                style: const TextStyle(color: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }
}
