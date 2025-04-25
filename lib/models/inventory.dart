class Inventory {
  final String? id;
  final String itemName;
  final String category;
  final String? description;
  final int quantity;
  final String? serialNumber;
  final DateTime purchaseDate;
  final String status;
  final String? assignedTo;
  final List<AssignedHistory>? assignedHistory;
  final String addedBy;
  final String companyId;

  Inventory({
    this.id,
    required this.itemName,
    required this.category,
    this.description,
    required this.quantity,
    this.serialNumber,
    required this.purchaseDate,
    required this.status,
    this.assignedTo,
    this.assignedHistory,
    required this.addedBy,
    required this.companyId,
  });

  factory Inventory.fromJson(Map<String, dynamic> json) {
    return Inventory(
      id: json['_id'],
      itemName: json['ItemName'],
      category: json['category'],
      description: json['description'],
      quantity: json['quantity'],
      serialNumber: json['serialNumber'],
      purchaseDate: DateTime.parse(json['purchaseDate']),
      status: json['status'],
      assignedTo: json['assignedTo'],
      assignedHistory: (json['assignedHistory'] as List)
          .map((e) => AssignedHistory.fromJson(e))
          .toList(),
      addedBy: json['addedBy'],
      companyId: json['companyId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'ItemName': itemName,
      'category': category,
      'description': description,
      'quantity': quantity,
      'serialNumber': serialNumber,
      'purchaseDate': purchaseDate.toIso8601String(),
      'status': status,
      'assignedTo': assignedTo,
      'assignedHistory': assignedHistory?.map((e) => e.toJson()).toList(),
      'addedBy': addedBy,
      'companyId': companyId,
    };
  }
}

class AssignedHistory {
  final String employee;
  final DateTime assignedAt;
  final DateTime? returnedAt;

  AssignedHistory({
    required this.employee,
    required this.assignedAt,
    this.returnedAt,
  });

  factory AssignedHistory.fromJson(Map<String, dynamic> json) {
    return AssignedHistory(
      employee: json['employee'],
      assignedAt: DateTime.parse(json['assignedAt']),
      returnedAt: json['returnedAt'] != null
          ? DateTime.parse(json['returnedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'employee': employee,
      'assignedAt': assignedAt.toIso8601String(),
      'returnedAt': returnedAt?.toIso8601String(),
    };
  }
}
