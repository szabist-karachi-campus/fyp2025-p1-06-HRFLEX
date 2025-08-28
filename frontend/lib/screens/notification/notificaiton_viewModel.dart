import 'dart:async';
import 'dart:developer';

import 'package:hrflex/models/local_notification.dart';
import 'package:hrflex/services/local_notification_service.dart';
import 'package:stacked/stacked.dart';

class NotificaitonViewmodel extends BaseViewModel {
  final notificationService = NotificationService();

  Future<void> onInit() async {
    await notificationService.fetchNotifications();

    // Wait for stream to emit notifications
    // await Future.delayed(const Duration(milliseconds: 300));

    final List<LocalNotification> notifications =
        await notificationService.notificationsStream.first;

    log("notificaion ${notifications[1].timestamp.toString()}");

    // Mark all unread notifications as read
    for (final notif in notifications) {
      if (!notif.isRead) {
        await notificationService.markAsRead(notif.id);
      }
    }
  }
}
