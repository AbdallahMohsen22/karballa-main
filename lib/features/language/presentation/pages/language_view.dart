import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../generated/l10n.dart';
import '../../../../../material_app.dart';
import '../../../../core/core.dart';

class LanguageView extends StatelessWidget {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(Dimensions.p12),
            child: Column(
              children: [
                hGap120,
                ...['en', 'ar'].map(
                  (lang) {
                    return RadioListTile(
                      value: lang,
                      activeColor: context.customColors.onSecondary,
                      groupValue: Intl.getCurrentLocale(),
                      onChanged: (value) {
                        MyApp.setLocale(context, Locale(lang));
                        CacheHelper.changeAppLang(context, lang);
                      },
                      title: Text(lang == 'en' ? "English" : 'العربية'),
                    );
                  },
                ),
                hGap100,
              ],
            ),
          ),
          CustomAppBar(
            title: S.of(context).language,
            onTap: () => context.pop(false),
          ),
        ],
      ),
    );
  }
}
