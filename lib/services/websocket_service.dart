// import 'dart:convert';
// import 'dart:developer';

// import 'package:web_socket_channel/io.dart';
// import 'package:flutter_foreground_task/flutter_foreground_task.dart';
// import 'notification_service.dart';

// class WebSocketService {
//   static IOWebSocketChannel? _channel;

//   static void connectToWebSocket(String hrId) {
//     try {
//       _channel = IOWebSocketChannel.connect("ws://192.168.100.89:3000");

//       log("WebSocket connected");
//       _channel!.sink.add('{"hrId": "$hrId"}');

//       _channel!.stream.listen(
//         (message) {
//           final data = message;
//           log("Received WebSocket message: $data");
//           final jsData = jsonDecode(data);
//           if (data.contains("leave_request")) {
//             NotificationService.showNotification(
//                 "Leave Request", "${jsData['message']}!");
//           }
//         },
//         onError: (error) {
//           log("WebSocket error: $error");
//         },
//         onDone: () {
//           log("WebSocket connection closed");
//         },
//       );
//     } catch (e) {
//       log("Error while connecting to WebSocket: $e");
//     }
//   }

//   static void disconnect() {
//     _channel?.sink.close();
//   }
// }

// void startBackgroundTask(String hrId) {
//   log("Starting background task...");
//   WebSocketService.connectToWebSocket(hrId);
//   try {
//     // FlutterForegroundTask.startService(
//     //   notificationTitle: 'HRFlex is running',
//     //   notificationText: 'Listening for notifications',
//     //   callback: () {
//     //     print("Callback triggered");
//     //     log("Callback triggered");
//     //     try {
//     //       WebSocketService.connectToWebSocket(hrId);
//     //     } catch (e) {
//     //       log(e.toString());
//     //     }
//     //   },

//     // );
//   } catch (e) {
//     log(e.toString());
//   }
// }
