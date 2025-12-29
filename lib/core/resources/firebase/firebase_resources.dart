import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import '../../core.dart';

class FirebaseResources {
  Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
  }

  Future<void> android() async {
    FirebaseMessaging.instance.requestPermission();
    final FirebaseMessaging messaging = FirebaseMessaging.instance;
    AppVars.fcmToken = await messaging.getToken();
    logI("Device Token: ${AppVars.fcmToken}");

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      logW("onMessageOpenedApp: ${message.data}");
      if (message.data["product_id"] == null) {
        navigatorKey.currentState!.context.pushNamed(notificationsPageRoute);
      } else {
        navigatorKey.currentState!.context.pushNamed(
          unitDetailsPageRoute,
          arguments: UnitDetailsArgs(
            unitDetails: UnitDetailsEntity(
              id: int.parse(
                message.data["product_id"],
              ),
            ),
          ),
        );
      }
    });
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        logW("getInitialMessage: ${message.data}");
        if (message.data["product_id"] == null) {
          navigatorKey.currentState!.context.pushNamed(notificationsPageRoute);
        } else {
          navigatorKey.currentState!.context.pushNamed(
            unitDetailsPageRoute,
            arguments: UnitDetailsArgs(
              unitDetails: UnitDetailsEntity(
                id: int.parse(
                  message.data["product_id"],
                ),
              ),
            ),
          );
        }
      }
    });
  }

  Future<void> ios() async {
    final FirebaseMessaging messaging = FirebaseMessaging.instance;
    final NotificationSettings settings = await messaging.requestPermission();
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      logI('User granted permission');
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      logW('User granted provisional permission');
    } else {
      logE('User declined or has not accepted permission');
    }

    AppVars.fcmToken = await messaging.getToken();
    logI("Device Token: ${AppVars.fcmToken}");

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      logW("onMessageOpenedApp: ${message.data}");
      if (message.data["product_id"] == null) {
        navigatorKey.currentState!.context.pushNamed(notificationsPageRoute);
      } else {
        navigatorKey.currentState!.context.pushNamed(
          unitDetailsPageRoute,
          arguments: UnitDetailsArgs(
            unitDetails: UnitDetailsEntity(
              id: int.parse(
                message.data["product_id"],
              ),
            ),
          ),
        );
      }
    });
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        logW("getInitialMessage: ${message.data}");
        if (message.data["product_id"] == null) {
          navigatorKey.currentState!.context.pushNamed(notificationsPageRoute);
        } else {
          navigatorKey.currentState!.context.pushNamed(
            unitDetailsPageRoute,
            arguments: UnitDetailsArgs(
              unitDetails: UnitDetailsEntity(
                id: int.parse(
                  message.data["product_id"],
                ),
              ),
            ),
          );
        }
      }
    });
  }
}
