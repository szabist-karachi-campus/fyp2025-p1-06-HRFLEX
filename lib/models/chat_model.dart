class ChatModel {
  final String senderId;
  final String receiverId;
  final String message;
  final String timestamp;
  final bool isMe; //  if the message is sent by the current user

  ChatModel({
    required this.senderId,
    required this.receiverId,
    required this.message,
    required this.timestamp,
    required this.isMe,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json, String currentUserId) {
    return ChatModel(
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      message: json['message'],
      timestamp: json['timestamp'],
      isMe: json['senderId'] ==
          currentUserId, // Check if the message is from the current user
    );
  }

  // Convert ChatModel to JSON (for sending to the server)
  Map<String, dynamic> toJson() {
    return {
      'senderId': senderId,
      'receiverId': receiverId,
      'message': message,
      'timestamp': timestamp,
    };
  }
}
