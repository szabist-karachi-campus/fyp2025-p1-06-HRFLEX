import 'package:hrflex/models/inventory_logs.dart';
import 'package:hrflex/repositories/inventory_repository.dart';
import 'package:stacked/stacked.dart';

class InventoryHistoryViewmodel extends BaseViewModel {
  List<InventoryLogModel> logs = [];

  bool isLoading = false;

  Future<void> fetchLogs(String inventoryId) async {
    isLoading = true;
    notifyListeners();

    final response = await InventoryRepository().getInventoryLogs(inventoryId);
    if (response[0] == true) {
      logs = List<InventoryLogModel>.from(response[1]);
    }

    isLoading = false;
    notifyListeners();
  }
}
