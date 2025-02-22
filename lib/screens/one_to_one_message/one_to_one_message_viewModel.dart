import 'package:flutter/material.dart';
import 'package:hrflex/models/chat_model.dart';
import 'package:hrflex/services/chat_socket_service.dart';
import 'package:stacked/stacked.dart';

class OneToOneMessageViewmodel extends BaseViewModel {
  final ChatSocketService _chatSocketService;
  TextEditingController msgController = TextEditingController();

  bool isFocus = false;

  List<ChatModel> _messages = []; // Store messages
  List<ChatModel> get messages => _messages; // Getter for UI

  OneToOneMessageViewmodel(this._chatSocketService);

  void connectUser(String userId) {
    _chatSocketService.connect(userId);

    _chatSocketService.socket?.on('receinveMessage', (data) {
      ChatModel newMessage = ChatModel.fromJson(data, userId);
      _messages.add(newMessage);
      notifyListeners();
    });
  }

  String? messageValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Message cannot be empty';
    }

    // List of inappropriate words (expand as needed)
    List<String> bannedWords = [
      'damn',
      'hell',
      'stupid',
      'idiot',
      'crap',
      'dumb',
      'shit',
      'fuck',
      'bitch',
      'bastard',
      'asshole',
      'moron',
      'jerk',
      'loser',
      'retard',
      'suck',
      'piss',
      'cock',
      'dick',
      'pussy',
      'cunt',
      'slut',
      'whore'
    ];

    // Check if the message contains any banned words
    for (String word in bannedWords) {
      if (value.toLowerCase().contains(word)) {
        return 'Please avoid inappropriate language';
      }
    }

    return null; // No validation error
  }

  void sendMessage(String senderId, String receiverId, String message) {
    ChatModel newMessage = ChatModel(
        senderId: senderId,
        receiverId: receiverId,
        message: message,
        timestamp: DateTime.now().millisecondsSinceEpoch.toString(),
        isMe: true);

    _messages.add(newMessage);

    _chatSocketService.sendMessage(senderId, receiverId, message);

    msgController.clear();
    notifyListeners(); // Refresh UI
  }

  @override
  void dispose() {
    _chatSocketService.disconnect();
    msgController.dispose();
    super.dispose();
  }
}
