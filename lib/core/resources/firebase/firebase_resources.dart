import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import '../../core.dart';

class FirebaseResources {
  Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
  }

  Future<void> android() async {
    final FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request permission (mostly for Android 13+)
    await messaging.requestPermission();

    AppVars.fcmToken = await messaging.getToken();
    logI("Android Device Token: ${AppVars.fcmToken}");

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    _setupInteractions();
  }

  Future<void> ios() async {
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

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    _setupInteractions();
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
    if (message.data["product_id"] == null) {
      navigatorKey.currentState?.context.pushNamed(notificationsPageRoute);
    } else {
      navigatorKey.currentState?.context.pushNamed(
        unitDetailsPageRoute,
        arguments: UnitDetailsArgs(
          unitDetails: UnitDetailsEntity(
            id: int.tryParse(message.data["product_id"].toString()) ?? 0,
          ),
        ),
      );
    }
  }
}
