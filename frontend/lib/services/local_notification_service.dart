import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/local_notification.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;

  final _controller = StreamController<List<LocalNotification>>.broadcast();
  Stream<List<LocalNotification>> get notificationsStream => _controller.stream;

  final String? _baseurl = dotenv.env['BASEURL'];
  final String userId = GlobalizationEmployee.employee?.id ??
      GlobalizationCompany.company?.id ??
      "";

  NotificationService._internal();

  /// Fetch all notifications for the user
  Future<void> fetchNotifications() async {
    try {
      final response =
          await http.get(Uri.parse("$_baseurl/get_notificaiton/$userId"));

      if (response.statusCode == 200) {
        final List decoded = jsonDecode(response.body);
        final List<LocalNotification> list =
            decoded.map((json) => LocalNotification.fromJson(json)).toList();

        if (!_controller.isClosed) {
          _controller.add(list);
        }
      } else {
        log("❌ Failed to fetch notifications: ${response.body}");
      }
    } catch (e) {
      log("❌ Exception in fetchNotifications: $e");
    }
  }

  /// Mark a notification as read
  Future<void> markAsRead(String id) async {
    try {
      final response =
          await http.put(Uri.parse("$_baseurl/mark_notification_read/$id"));

      if (response.statusCode == 200) {
        await fetchNotifications();
      } else {
        print("❌ Failed to mark as read: ${response.body}");
      }
    } catch (e) {
      print("❌ Exception in markAsRead: $e");
    }
  }

  String? _lastSavedHash;
  DateTime? _lastSavedTime;

  /// Store a notification after receiving it
  Future<void> storeNotification(String title, String body, String targetScreen,
      String role, String roomId) async {
    // 🔒 Check if this exact title was just saved
    final currentHash = "$title|$body|$targetScreen|$role|$roomId";
    final now = DateTime.now();

    if (_lastSavedHash == currentHash &&
        _lastSavedTime != null &&
        now.difference(_lastSavedTime!).inSeconds < 3) {
      print("🔁 Skipping duplicate notification: $title");
      return;
    }

    _lastSavedHash = currentHash;
    _lastSavedTime = now;

    try {
      final response = await http.post(
        Uri.parse("$_baseurl/create_notificaition"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "userId": userId,
          "title": title,
          "body": body,
          "targetScreen": targetScreen,
          "role": role,
          'roomId': roomId
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        await fetchNotifications();
      } else {
        print("❌ Failed to store notification: ${response.body}");
      }
    } catch (e) {
      print("❌ Exception in storeNotification: $e");
    }
  }

  void dispose() {
    _controller.close();
  }
}
