import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:googleapis_auth/auth_io.dart' as auth;

import '../../core.dart';

class FirebaseNotificationsManager {
  static Future<String> getAccessToken() async {
    final Map<String, String> serviceAccountJson =
        FirebaseConstants.firebaseMessagingServiceKey;

    logI({
      "serviceAccountJson": serviceAccountJson
    });

    final List<String> scopes = [
      "https://www.googleapis.com/auth/userinfo.email",
      "https://www.googleapis.com/auth/firebase.database",
      "https://www.googleapis.com/auth/firebase.messaging",
    ];

    final client = await auth.clientViaServiceAccount(
      auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
      scopes,
    );

    final auth.AccessCredentials accessCredits =
        await auth.obtainAccessCredentialsViaServiceAccount(
      auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
      scopes,
      client,
    );

    client.close();
    logW(accessCredits.accessToken.data);
    return accessCredits.accessToken.data;
  }

  static Future<void> sendNotification(
      String fcmDeviceToken, String title, String body) async {
    final String accessToken = await getAccessToken();

    final Map<String, dynamic> message = <String, dynamic>{
      "message": {
        "token": fcmDeviceToken,
        "notification": {
          "title": title,
          "body": body,
        },
        "data": {"route": "serviceScreen"}
      }
    };

    final Dio dio = DioFactory.dio!;

    final response = await dio.post(
      FirebaseConstants.endpointFCM,
      data: jsonEncode(message),
      options: Options(
        headers: {
          "content-type": "application/json",
          "Authorization": "Bearer $accessToken",
        },
      ),
    );

    if (response.statusCode == 200) {
      logW("Notification sent successfully");
    } else {
      logI(
          "Failed to send notification with error: ${response.statusCode}, ${response.statusMessage}");
    }
  }
}
