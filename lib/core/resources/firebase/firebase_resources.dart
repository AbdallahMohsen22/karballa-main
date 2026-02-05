import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import '../../core.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

class FirebaseResources {
  Future<void> android() async {
    try {
      final FirebaseMessaging messaging = FirebaseMessaging.instance;

      // Request permission (mostly for Android 13+)
      await messaging.requestPermission();

      String? token = await messaging.getToken();
      if (token == null) {
        // Retry once if token is null
        await Future.delayed(const Duration(seconds: 2));
        token = await messaging.getToken();
      }

      AppVars.fcmToken = token;
      logI("Android Device Token: ${AppVars.fcmToken}");

      FirebaseMessaging.onBackgroundMessage(
          _firebaseMessagingBackgroundHandler);
      _setupInteractions();
    } catch (e, s) {
      logE("Error during Android Firebase setup: $e");
      FirebaseCrashlytics.instance
          .recordError(e, s, reason: "Android Firebase setup failed");
    }
  }

  Future<void> ios() async {
    try {
      final FirebaseMessaging messaging = FirebaseMessaging.instance;

      // Essential for iOS foreground notifications
      await messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

      final NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        logI('User granted permission');
      } else if (settings.authorizationStatus ==
          AuthorizationStatus.provisional) {
        logW('User granted provisional permission');
      } else {
        logE('User declined or has not accepted permission');
      }

      // On iOS, we might need to wait for APNS token
      String? token = await messaging.getToken();
      if (token == null) {
        // Retry once if token is null
        await Future.delayed(const Duration(seconds: 2));
        token = await messaging.getToken();
      }

      AppVars.fcmToken = token;
      logI("iOS Device Token: ${AppVars.fcmToken}");

      FirebaseMessaging.onBackgroundMessage(
          _firebaseMessagingBackgroundHandler);
      _setupInteractions();
    } catch (e, s) {
      logE("Error during iOS Firebase setup: $e");
      FirebaseCrashlytics.instance
          .recordError(e, s, reason: "iOS Firebase setup failed");
    }
  }

  void _setupInteractions() {
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        _handleMessage(message);
      }
    });

    // Also handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      logI("Foreground Message: ${message.notification?.title}");
    });
  }

  void _handleMessage(RemoteMessage message) {
    logW("Notification Interaction: ${message.data}");
    final productId = message.data["product_id"];
    if (productId == null) {
      navigatorKey.currentState?.context.pushNamed(notificationsPageRoute);
    } else {
      navigatorKey.currentState?.context.pushNamed(
        unitDetailsPageRoute,
        arguments: UnitDetailsArgs(
          unitDetails: UnitDetailsEntity(
            id: int.tryParse(productId.toString()) ?? 0,
          ),
        ),
      );
    }
  }
}
