class Ticket {
  final String? id;
  final String title;
  final String description;
  final String category;
  final String priority;
  final String status;
  final String createdBy;
  final String? assignedTo;
  final String companyId;
  final DateTime? resolvedAt;
  final bool? reopened;

  Ticket({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.status,
    required this.createdBy,
    this.assignedTo,
    required this.companyId,
    this.resolvedAt,
    this.reopened,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      id: json['_id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      priority: json['priority'],
      status: json['status'],
      createdBy: json['createdBy'],
      assignedTo: json['assignedTo'],
      companyId: json['companyId'],
      resolvedAt: json['resolvedAt'] != null
          ? DateTime.parse(json['resolvedAt'])
          : null,
      reopened: json['reopened'] ?? false,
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
