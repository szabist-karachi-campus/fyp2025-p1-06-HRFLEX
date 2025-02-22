import 'dart:developer';

import 'package:socket_io_client/socket_io_client.dart' as io;

class ChatSocketService {
  io.Socket? socket;

  void connect(String userId) {
    if (socket != null && socket!.connected) {
      print("Already connected to WebSocket!");
      return;
    }

    socket = io.io("ws://192.168.100.89:3000", <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false, // Fix: Allow autoConnect
    });

    socket!.connect();

    socket!.onConnect((_) {
      log("Connected to Server");
      socket!.emit('join', userId);
    });

    socket!.on('receiveMessage', (data) {
      print("New Message from ${data['senderId']}: ${data['message']}");
    });

    socket!.onDisconnect((_) => print('Disconnected from server'));

    socket!.onError((error) {
      print("Socket Error: $error");
    });

    socket!.onConnectError((error) {
      print("Connection Error: $error");
    });
  }

  void sendMessage(String senderId, String receiverId, String message) {
    if (socket == null || !socket!.connected) {
      print("Socket is not connected!");
      return;
    }

    socket!.emit('sendMessage', {
      'senderId': senderId,
      'receiverId': receiverId,
      'message': message,
    });
  }

  void disconnect() {
    if (socket != null) {
      socket!.disconnect();
      socket = null;
      print("Socket disconnected");
    }
  }
}
