import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';

import 'core/core.dart';
import 'firebase_options.dart';
import 'material_app.dart';

void main() => runZonedGuarded(_runMyApp, _reportError);

Future<void> _runMyApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform);
    await AppInitializer(AppConfig.getInstance()).init();
  // final initialResource = await _loadInitialResource();
  final currentLocale = await CacheHelper.getAppLocale();
  final deviceId = await DeviceUtils.getDeviceId();
  logI(deviceId);
  runApp(Phoenix(child: MyApp(currentLang: currentLocale)));
}

void _reportError(Object error, StackTrace stackTrace) {
  logDartError(error, stackTrace);

  // report by Firebase Crashlytics here
  FirebaseCrashlytics.instance.recordError(
    error, 
    stackTrace, 
    fatal: true,
    information: ["diagnostics", "versions 1.0.0"],
    );
}
