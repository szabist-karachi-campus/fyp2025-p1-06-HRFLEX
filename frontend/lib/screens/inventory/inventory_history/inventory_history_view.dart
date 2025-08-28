import 'package:flutter/material.dart';
import 'package:hrflex/screens/inventory/inventory_history/inventory_history_viewModel.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class InventoryHistoryView extends StatelessWidget {
  final String inventoryId;

  const InventoryHistoryView(this.inventoryId, {super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => InventoryHistoryViewmodel(),
      onViewModelReady: (viewModel) => viewModel.fetchLogs(inventoryId),
      builder: (context, viewModel, child) {
        return Scaffold(
            appBar: AppBar(
              title: const Text("Inventory Log History"),
              backgroundColor: Colors.deepPurple,
            ),
            body:
                // viewModel.isLoading
                //     ? const Center(child: CircularProgressIndicator())
                //     :
                viewModel.logs.isEmpty
                    ? const Center(child: Text("No logs found"))
                    : ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: viewModel.logs.length,
                        itemBuilder: (context, index) {
                          final log = viewModel.logs[index];
                          return Card(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            elevation: 3,
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            child: ListTile(
                              leading:
                                  Icon(Icons.history, color: Colors.blueGrey),
                              title: Text(
                                log.action.toUpperCase(),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (log.note.isNotEmpty)
                                    Text("Note: ${log.note}"),
                                  Text(
                                    "By: ${log.performedBy}",
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                  Text(
                                    "At: ${DateFormat('yyyy-MM-dd – kk:mm').format(log.createdAt)}",
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }));
      },
    );
  }
}
