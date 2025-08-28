import 'dart:developer';

import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ChatService {
  late IO.Socket socket;

  final String? _socketURL = dotenv.env['SOCKETURL'];

  void connect() {
    socket = IO.io(
        _socketURL, IO.OptionBuilder().setTransports(['websocket']).build());

    socket.onConnect((_) => log("[Chat Service Socket] Connected"));
    socket.on('receive_message', (data) {
      log("[On Connect] New message: $data");
    });
  }

  void joinRoom(String roomId) {
    socket.emit('join_room', {
      'roomId': roomId,
      "userId": GlobalizationEmployee.employee?.id ??
          GlobalizationCompany.company?.id ??
          "",
    });
    log("[Socket io ]Joined Room");
  }

  void sendMessage(
      {required String roomId,
      required String senderId,
      required String content,
      String type = 'text',
      String? mediaUrl}) {
    socket.emit('send_message', {
      'roomId': roomId,
      'sender': senderId,
      'content': content,
      'type': type,
      'mediaUrl': mediaUrl,
    });
  }

  void disconnect() => socket.disconnect();
}
