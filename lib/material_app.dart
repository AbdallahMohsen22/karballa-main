import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/core.dart';
import 'generated/l10n.dart';
import 'main_view.dart';

class MyApp extends StatefulWidget {
  final Locale currentLang;

  const MyApp({required this.currentLang, super.key});

  static Future<void> setLocale(BuildContext context, Locale newLocale) async {
    final _MyAppState? state = context.findAncestorStateOfType<_MyAppState>();
    state!.changeLanguage(newLocale);
  }

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Locale _locale;

  void changeLanguage(Locale newLocale) {
    setState(() {
      _locale = newLocale;
    });
  }

  @override
  void initState() {
    super.initState();
    _locale = widget.currentLang;

    // FirebaseMessaging.onMessage.listen(
    //   (RemoteMessage message) {
    //     context.defaultSnackBar(
    //       title: message.notification?.title ?? AppConstants.unknownStringValue,
    //       description:
    //           message.notification?.body ?? AppConstants.unknownStringValue,
    //     );
    //   },
    // );
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(
          Dimensions.designDeviceWidth, Dimensions.designDeviceHeight),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (ctx, child) {
        return MaterialApp(
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.lightTheme,
          themeMode: ThemeMode.light,
          locale: _locale,
          localizationsDelegates: const [
            S.delegate,
            CountryLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          title: UiConstants.appName,
          onGenerateRoute: AppRouters.routeGenerator,
          navigatorObservers: [RouteLogger()],
          home: child,
        );
      },
      child: const MainView(),
    );
  }
}

