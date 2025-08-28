class ChatRoom {
  final String id;
  final String? name;
  final bool isGroup;
  final List<String> participants;
  final String companyId;
  final String createdBy;
  final DateTime createdAt;

  ChatRoom({
    required this.id,
    this.name,
    required this.isGroup,
    required this.participants,
    required this.companyId,
    required this.createdBy,
    required this.createdAt,
  });

  factory ChatRoom.fromJson(Map<String, dynamic> json) {
    return ChatRoom(
      id: json['_id'],
      name: json['name'], // will be null for 1-to-1 chat
      isGroup: json['isGroup'],
      participants: List<String>.from(json['participants']),
      companyId: json['company'],
      createdBy: json['createdBy'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'isGroup': isGroup,
      'participants': participants,
      'company': companyId,
      'createdBy': createdBy,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
