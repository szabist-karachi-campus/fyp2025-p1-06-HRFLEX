import 'dart:convert';
import 'dart:developer';

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import "package:flutter_dotenv/flutter_dotenv.dart";

class OneSignalNotificationServices {
  final String? _appID = dotenv.env['APP_ID'];
  final GlobalKey<NavigatorState>? navigatorKey;

  OneSignalNotificationServices({this.navigatorKey});

  void initalOneSignal() {
    OneSignal.initialize(_appID!);
    OneSignal.Notifications.requestPermission(false);
    initAwesomeNotification();

    // Set up notification listeners
    _setupNotificationHandlers();
  }

  void _setupNotificationHandlers() {
    // Listen for notification will show in foreground
    OneSignal.Notifications.addForegroundWillDisplayListener((event) {
      event.preventDefault();

      final notification = event.notification;

      // log("Raw Payload: ${notification.rawPayload}");

      final custom = jsonDecode(notification.rawPayload!['custom']);
      final additionalData = custom['a'];
      final body = notification.rawPayload!['alert'];

      final profileImage = additionalData?['profile_image'];
      final username = additionalData?['username'];

      log("image--- ${profileImage.toString()}");

      if (profileImage != null) {
        showProfileNotification(
            "New Leave Request from ${username}", profileImage, body);
      }
    });

    // // Listen for notification opened
    // OneSignal.Notifications.addClickListener((event) {
    //   log("NOTIFICATION CLICKED: ${event.notification.notificationId}");
    //   log("Launch URL: ${event.notification.launchUrl}");
    //   log("Additional data: ${event.notification.additionalData}");

    //   // Handle notification click (navigate to specific screen, etc.)
    // });
  }

  Future<String?> setupOneSignal() async {
    // Send this playerId to your backend to associate it with the logged-in user
    final playerId = await OneSignal.User.pushSubscription.id;
    log(playerId ?? "No player ID available yet");
    return playerId;
  }

  Future<void> playerId() async {
    final playerId = await OneSignal.User.pushSubscription.id;
    print("🔔 OneSignal Player ID: $playerId");
  }

  // Method to handle setting external user ID (useful for connecting with your user system)
  Future<void> setExternalUserId(String userId) async {
    try {
      await OneSignal.login(userId);
      log("External user ID set: $userId");
    } catch (e) {
      log("Error setting external user ID: $e");
    }
  }

  void initAwesomeNotification() {
    AwesomeNotifications().initialize(
      null, // icon resource for Android (use null if you want default app icon)
      [
        NotificationChannel(
          channelKey: 'basic_channel',
          channelName: 'Basic Notifications',
          channelDescription: 'Notification channel for profile messages',
          defaultColor: const Color(0xFF9D50DD),
          importance: NotificationImportance.High,
          channelShowBadge: true,
        )
      ],
    );
  }

  void showProfileNotification(String title, String imageUrl, String body) {
    AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: 123,
        channelKey: 'basic_channel',
        title: title,
        body: body,
        largeIcon: imageUrl,
        notificationLayout: NotificationLayout.BigPicture,
      ),
    );
  }

  void OneSignalLogout() {
    OneSignal.logout();
  }
}
