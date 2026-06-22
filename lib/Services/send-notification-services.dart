// ignore_for_file: avoid_print

import 'dart:convert';
import 'package:http/http.dart' as http;

import 'get-server-key.dart';

class SendNotificationService {
  static Future<void> sendNotificationUsingApi({
    required String token,
    required String title,
    required String body,
    required Map<String, dynamic> data,
  }) async {
    try {
      String accessToken =
      await GetKeyServices().getServerKeyToken();

      const String url =
          "https://fcm.googleapis.com/v1/projects/easyshopping-ce06a/messages:send";

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $accessToken",
        },
        body: jsonEncode({
          "message": {
            "token": token,
            "notification": {
              "title": title,
              "body": body,
            },
            "data": data.map(
                  (key, value) => MapEntry(key, value.toString()),
            ),
          }
        }),
      );

      print("Status Code: ${response.statusCode}");
      print("Response: ${response.body}");

      if (response.statusCode == 200) {
        print("Notification Sent Successfully");
      } else {
        print("Failed to Send Notification");
      }
    } catch (e) {
      print("Notification Error: $e");
    }
  }
}