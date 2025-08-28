class LocalNotification {
  final String id;
  final String title;
  final String body;
  final String targetScreen;
  final String role;
  String? roomId;
  final DateTime timestamp;
  bool isRead;

  LocalNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    required this.isRead,
    required this.targetScreen,
    required this.role,
    this.roomId,
  });

  factory LocalNotification.fromJson(Map<String, dynamic> json) {
    return LocalNotification(
      id: json['_id'],
      title: json['title'] ?? "",
      body: json['body'] ?? "",
      role: json['role'] ?? "",
      roomId: json['roomId'] ?? "",
      targetScreen: json['targetScreen'] ?? "",
      timestamp: DateTime.parse(json['timestamp']),
      isRead: json['isRead'],
    );
  }
}
