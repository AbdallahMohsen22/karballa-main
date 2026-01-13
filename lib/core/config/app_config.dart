import 'dart:ui';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:universal_platform/universal_platform.dart';

import '../core.dart';

class AppConfig extends ApplicationConfig {
  factory AppConfig.getInstance() {
    return _instance;
  }

  AppConfig._();

  static final AppConfig _instance = AppConfig._();

  @override
  Future<void> config() async {
    // Init talker
    initTalker();

    // Set Bloc observer
    Bloc.observer = appCubitObserver;

    // Setup HydratedStorage
    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: UniversalPlatform.isWeb
          ? HydratedStorage.webStorageDirectory
          : await getApplicationDocumentsDirectory(),
    );

    // Initialize Hive
    await HiveFactory.create();

    // Initialize screen size utility
    await ScreenUtil.ensureScreenSize();

    // Configure dependencies
    configureDependencies();

    // Set error widget builder
    ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: ErrorWidgetClass(
            errorDetails: errorDetails,
          ),
        ),
      );
    };

    // Set Flutter error handling
    FlutterError.onError = (FlutterErrorDetails details) {
      logFlutterError(details);
      FirebaseCrashlytics.instance.recordError(
        details.exception,
        details.stack,
        fatal: true,
        reason: details.summary,
        information: ["Flutter Error"],
      );
    };

    // Set platform-level error handling
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(
        error,
        stack,
        fatal: true,
      );
      return true;
    };

    // Enable Crashlytics based on the platform
    if (UniversalPlatform.isAndroid) {
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
      await FirebaseResources().android();
    } else if (UniversalPlatform.isIOS) {
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
      await FirebaseResources().ios();
    }
  }
}
