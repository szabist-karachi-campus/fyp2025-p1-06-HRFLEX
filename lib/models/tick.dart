class Ticket {
  final String? id;
  final String title;
  final String description;
  final String category;
  final String priority;
  final String status;
  final String createdBy;
  final List<String>? assignedTo;
  final String companyId;
  final DateTime? resolvedAt;
  final bool? reopened;
  DateTime? createdAt;
  DateTime? updatedAt;

  Ticket(
      {this.id,
      required this.title,
      required this.description,
      required this.category,
      required this.priority,
      required this.status,
      required this.createdBy,
      required this.companyId,
      this.assignedTo,
      this.resolvedAt,
      this.reopened,
      this.createdAt,
      this.updatedAt});

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      id: json['_id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      priority: json['priority'],
      status: json['status'],
      createdBy: json['createdBy'],
      assignedTo: (json['assignedTo'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      companyId: json['companyId'],
      resolvedAt: json['resolvedAt'] != null
          ? DateTime.parse(json['resolvedAt'])
          : null,
      reopened: json['reopened'] ?? false,
      createdAt:
          json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'description': description,
      'category': category,
      'priority': priority,
      'status': status,
      'createdBy': createdBy,
      'assignedTo': assignedTo,
      'companyId': companyId,
      'resolvedAt': resolvedAt?.toIso8601String(),
      'reopened': reopened,
    };
  }
}
