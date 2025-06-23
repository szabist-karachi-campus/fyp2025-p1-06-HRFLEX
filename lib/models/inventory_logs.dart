class InventoryLogModel {
  final String id;
  final String inventoryId;
  final String action;
  final String performedBy;
  final String note;
  final DateTime createdAt;

  InventoryLogModel({
    required this.id,
    required this.inventoryId,
    required this.action,
    required this.performedBy,
    required this.note,
    required this.createdAt,
  });

  factory InventoryLogModel.fromJson(Map<String, dynamic> json) {
    return InventoryLogModel(
      id: json['_id'],
      inventoryId: json['inventoryId'],
      action: json['action'],
      performedBy: json['performedBy'],
      note: json['note'] ?? "",
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
