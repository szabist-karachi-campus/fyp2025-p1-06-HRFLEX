class Inventory {
  String? id;
  String itemName;
  String? itemImage;
  String category;
  String? description;
  String quantity;
  String? serialNumber;
  DateTime purchaseDate;
  String? status;
  String? assignedTo;
  List<AssignedHistory>? assignedHistory;
  String addedBy;
  String companyId;

  Inventory({
    this.id,
    required this.itemName,
    this.itemImage,
    required this.category,
    this.description,
    required this.quantity,
    this.serialNumber,
    required this.purchaseDate,
    this.status,
    this.assignedTo,
    this.assignedHistory,
    required this.addedBy,
    required this.companyId,
  });

  factory Inventory.fromJson(Map<String, dynamic> json) {
    return Inventory(
      id: json['_id'],
      itemName: json['ItemName'],
      itemImage: json['ItemImage'] ?? "",
      category: json['category'],
      description: json['description'],
      quantity: json['quantity'].toString(),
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
    final Map<String, dynamic> data = {
      'ItemName': itemName,
      'ItemImage': itemImage,
      'category': category,
      'quantity': quantity,
      'serialNumber': serialNumber,
      'purchaseDate': purchaseDate.toIso8601String(),
      'addedBy': addedBy,
      'companyId': companyId,
    };

    if (id != null) data['_id'] = id;
    if (description != null && description!.isNotEmpty) {
      data['description'] = description;
    }
    if (serialNumber != null && serialNumber!.isNotEmpty) {
      data['serialNumber'] = serialNumber;
    }
    if (status != null && status!.isNotEmpty) {
      data['status'] = status;
    }
    if (assignedTo != null && assignedTo!.isNotEmpty) {
      data['assignedTo'] = assignedTo;
    }
    if (assignedHistory != null && assignedHistory!.isNotEmpty) {
      data['assignedHistory'] =
          assignedHistory!.map((e) => e.toJson()).toList();
    }

    return data;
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
