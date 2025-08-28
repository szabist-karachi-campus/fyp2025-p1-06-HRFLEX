import 'package:flutter/material.dart';
import 'package:hrflex/models/inventory.dart';
import 'package:intl/intl.dart';

Widget buildAssignedInventoryCard(BuildContext context, Inventory inventory) {
  final assignedAt = inventory.assignedHistory?.isNotEmpty == true
      ? inventory.assignedHistory!.last.assignedAt
      : null;

  return Card(
    color: Colors.white,
    elevation: 4,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
              image:
                  inventory.itemImage != null && inventory.itemImage!.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(inventory.itemImage!),
                          fit: BoxFit.cover,
                        )
                      : null,
            ),
            child: inventory.itemImage == null || inventory.itemImage!.isEmpty
                ? const Icon(Icons.inventory_2, size: 32, color: Colors.grey)
                : null,
          ),
          const SizedBox(width: 14),

          // 📄 Info Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  inventory.itemName,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  "Category: ${inventory.category}",
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                ),
                if (inventory.serialNumber != null &&
                    inventory.serialNumber!.isNotEmpty)
                  Text(
                    "Serial: ${inventory.serialNumber}",
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                  ),
                if (assignedAt != null)
                  Text(
                    "Assigned: ${DateFormat.yMMMd().format(assignedAt)}",
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
              ],
            ),
          ),

          // 🎯 Status + Quantity
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _statusColor(inventory.status),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  inventory.status?.toUpperCase() ?? "N/A",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "Qty: ${inventory.quantity}",
                  style: TextStyle(
                    color: Colors.deepPurple.shade700,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Color _statusColor(String? status) {
  switch (status) {
    case 'assigned':
      return Colors.green;
    case 'damaged':
      return Colors.orange;
    case 'disposed':
      return Colors.red;
    case 'lost':
      return Colors.grey;
    default:
      return Colors.blueGrey;
  }
}
