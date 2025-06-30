enum MessageType { text, image, file }

class ChatMessage {
  final String? id;
  final String roomId;
  final String sender;
  String? senderImgUrl;
  final String content;
  final String? mediaUrl;
  final MessageType type;
  final DateTime timestamp;

  ChatMessage({
    required this.id,
    required this.roomId,
    required this.sender,
    this.senderImgUrl,
    required this.content,
    this.mediaUrl,
    required this.type,
    required this.timestamp,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['_id'],
      roomId: json['roomId'],
      sender: json['sender'],
      senderImgUrl: json['senderImgUrl'],
      content: json['content'],
      mediaUrl: json['mediaUrl'],
      type: _messageTypeFromString(json['type']),
      timestamp: DateTime.parse(json['timestamp']),
    );
  }

  static MessageType _messageTypeFromString(String type) {
    switch (type) {
      case 'image':
        return MessageType.image;
      case 'file':
        return MessageType.file;
      default:
        return MessageType.text;
    }
  }

  Map<String, dynamic> toJson() => {
        "_id": id,
        "roomId": roomId,
        "sender": sender,
        "senderImgUrl": senderImgUrl,
        "content": content,
        "mediaUrl": mediaUrl,
        "type": type.name,
        "timestamp": timestamp.toIso8601String(),
      };
}
