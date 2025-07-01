import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:hrflex/models/chat_room.dart';
import 'package:hrflex/repositories/chat_room_repository.dart';
import 'package:hrflex/services/local_notification_service.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';

@pragma("vm:entry-point")
Future<void> onActionReceivedMethod(ReceivedAction action) async {
  // ✅ Required: handle tap/click actions
  final payload = action.payload;
  final screen = payload?['targetScreen'] ?? 'Home';

  final role = payload?['role'] ?? "";
  final roomId = payload?['roomId'] ?? "";

  if (screen == "/one_to_one_chat_screen") {
    OneSignalNotificationServices.navigateTo(screen, role, roomId: roomId);
    return;
  }

  // Use a navigation service or global key to route
  OneSignalNotificationServices.navigateTo(screen, role);
}

class OneSignalNotificationServices {
  static final navigatorKey = GlobalKey<NavigatorState>();
  bool? isLogIn;
  final String? _appID = dotenv.env['APP_ID'];

  OneSignalNotificationServices();

  Future<void> initialize() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isLogIn = prefs.getBool("employeeLogIn") ??
        prefs.getBool('Companylogined') ??
        false;
    if (_appID == null) {
      log("OneSignal APP_ID is missing from .env");
      return;
    }

    OneSignal.initialize(_appID);
    OneSignal.Notifications.requestPermission(true);
    _initAwesomeNotification();
    _setupNotificationHandlers();

    AwesomeNotifications().setListeners(
      onActionReceivedMethod: onActionReceivedMethod,
    );
  }

  void _setupNotificationHandlers() {
    /// Foreground - App open
    OneSignal.Notifications.addForegroundWillDisplayListener((event) {
      event.preventDefault(); // prevent default banner

      final rawPayload = event.notification.rawPayload;
      log(" Foreground Notification: $rawPayload");

      try {
        final custom = rawPayload?['custom'];
        final decoded = custom != null ? jsonDecode(custom) : {};
        final additionalData = decoded?['a'];
        final body = rawPayload?['alert'];

        final profileImage = additionalData?['profile_image'];
        final username = additionalData?['username'];
        final title = rawPayload?['title'] ?? 'Notification';
        final targetScreen = additionalData?['targetScreen'];
        final role = additionalData?['role'];
        final roomId = additionalData?['username'] ?? "";
        if (targetScreen == "/one_to_one_chat_screen") {
          showSimpleNotification(
              title: title,
              body: body ?? '',
              targetScreen: targetScreen,
              role: role,
              roonId: roomId);
          // OneSignalNotificationServices.navigateTo(targetScreen, role,
          //     roomId: roomId);
          return;
        }

        showSimpleNotification(
          title: title,
          body: body ?? '',
          targetScreen: targetScreen,
        );
      } catch (e) {
        log(" Foreground parsing error: $e");
      }
    });

    /// Background /  Killed - Tap to open
    OneSignal.Notifications.addClickListener((event) {
      final data = event.notification.additionalData;

      log(" Notification Clicked with Data: $data");

      final screen = data?['targetScreen'] ?? 'Home';
      final role = data?['role'] ?? "";
      final roomId = data?['username'] ?? "";
      if (screen == "/one_to_one_chat_screen") {
        OneSignalNotificationServices.navigateTo(screen, role, roomId: roomId);
        return;
      }
      OneSignalNotificationServices.navigateTo(screen, role);
    });
  }

  Future<String?> setupOneSignal() async {
    final playerId = await OneSignal.User.pushSubscription.id;
    log("🎯 OneSignal Player ID: $playerId");
    return playerId;
  }

  Future<void> setExternalUserId(String userId) async {
    try {
      await OneSignal.login(userId);
      log("✅ External user ID set: $userId");
    } catch (e) {
      log("❌ Failed to set external user ID: $e");
    }
  }

  void _initAwesomeNotification() {
    AwesomeNotifications().initialize(
      'resource://drawable/logo',
      [
        NotificationChannel(
          channelKey: 'basic_channel',
          channelName: 'General Notifications',
          channelDescription: 'Channel for general updates',
          defaultColor: const Color(0xFF9D50DD),
          importance: NotificationImportance.High,
          channelShowBadge: true,
        )
      ],
    );
  }

  void showSimpleNotification(
      {required String title,
      required String body,
      required String targetScreen,
      String role = "",
      String roonId = ""}) {
    AwesomeNotifications().createNotification(
      content: NotificationContent(
          id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
          channelKey: 'basic_channel',
          title: title,
          body: body,
          payload: {
            'targetScreen': targetScreen,
            'role': role,
            'roomId': roonId
          }),
    );

    NotificationService()
        .storeNotification(title, body, targetScreen, role, roonId);
  }

  Future<void> OneSignalLogout() async {
    await OneSignal.logout();
    await OneSignal.User.pushSubscription.optOut();

    await AwesomeNotifications().cancelAll();
    await AwesomeNotifications().cancelAllSchedules();

    log("🚪 Logged out from OneSignal");
  }

  static Future<void> navigateTo(String screen, String role,
      {String roomId = ""}) async {
    final context = navigatorKey.currentContext;
    if (context == null) return;

    switch (screen) {
      case '/view_ticket':
        if (ModalRoute.of(context)?.settings.name != '/view_ticket') {
          Navigator.pushNamed(
            context,
            '/view_ticket',
            // ModalRoute.withName('/employee_dashboard'), // Keep only /home
            arguments: {'role': role},
          );
          break;
        }
      case '/view_inventory':
        if (ModalRoute.of(context)?.settings.name != '/view_inventory') {
          Navigator.pushNamed(
            context,
            '/view_inventory',
            // ModalRoute.withName('/employee_dashboard'), // Keep only /home
            arguments: {'role': role},
          );
        }
      case '/one_to_one_chat_screen':
        if (ModalRoute.of(context)?.settings.name !=
            '/one_to_one_chat_screen') {
          ChatRoom? room = await ChatRoomRepository().getChatRoomById(roomId);
          Future.delayed(Duration(milliseconds: 10));

          Navigator.pushNamed(
            context,
            '/one_to_one_chat_screen',
            // ModalRoute.withName('/employee_dashboard'), // Keep only /home
            arguments: {'room': room, 'role': role},
          );
        }
        break;
      // add other cases here...
      default:
        Navigator.pushNamed(context, '/home');
    }
  }
}
