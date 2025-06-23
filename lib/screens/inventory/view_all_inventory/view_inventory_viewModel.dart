// ignore_for_file: constant_pattern_never_matches_value_type

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/inventory.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/repositories/inventory_repository.dart';
import 'package:hrflex/repositories/profile_repository.dart';
import 'package:hrflex/screens/inventory/view_all_inventory/view_inventory_widget.dart';
import 'package:stacked/stacked.dart';

class ViewInventoryViewmodel extends BaseViewModel {
  bool isLoading = false;
  String currSVG = "";
  String selectedChoice = "All";
  Map<String, List<Inventory>> categoryMap = {};
  CommonWidgets commonWidgets = CommonWidgets();
  ViewInventoryWidget? viewInventoryWidget;

  List<ProfileAll> profileAll = [];
  ProfileAll? selectedUser;

  List<Inventory> allinventories = [];
  List<Inventory> currList = [];
  BuildContext context;
  InventoryRepository inventoryRepository = InventoryRepository();
  List<String> inventoryCategory = [
    "All",
    "Laptop",
    "Desktop",
    "Monitor",
    "Keyboard",
    "Mouse",
    "Headset",
    "Printer",
    "Scanner",
    "Mobile Phone",
    "Tablet",
    "Projector",
    "Networking Equipment",
    "Furniture",
    "Stationery",
    "Software License",
    "External Hard Drive",
    "Camera",
    "Power Supply",
    "Tools",
    "Other"
  ];

  void segregateCategories(List<Inventory> inventoryLists) {
    categoryMap.clear();

    for (var category in inventoryCategory) {
      categoryMap[category] =
          inventoryLists.where((item) => item.category == category).toList();
    }
  }

  Future<bool> getProfile() async {
    final id = GlobalizationCompany.company?.id ??
        GlobalizationEmployee.employee?.company_id ??
        "";

    profileAll = await ProfileRepository().getEmployeeProfiles(id);
    notifyListeners();

    if (profileAll.isNotEmpty) {
      return true;
    }
    CommonWidgets().snackBar("Something went wrong!", context);
    return false;
  }

  Future<void> getAllSelectedUsers(String inventoryId) async {
    // Pick the first user whose isSelected is true
    selectedUser = profileAll.firstWhere(
      (user) => user.isSelected == true,
    );
    log("[Inventory Assign] employee Id  ${selectedUser!.overview.employee_id}");
    log("[Inventory Assign]inventory item id  ${inventoryId}");
    log("[Inventory Assign]Company id  ${GlobalizationEmployee.employee?.company_id ?? ""}");

    isLoading = true;
    notifyListeners();
    await InventoryRepository()
        .assignInventory(inventoryId, selectedUser!.overview.employee_id,
            GlobalizationEmployee.employee?.company_id ?? "")
        .then(
      (value) {
        if (value[0] == true) {
          Navigator.pop(context);
          Navigator.pop(context);
          isLoading = false;
          notifyListeners();
          commonWidgets.successSnackBar("Succesfully Assigned", context);
        } else {
          Navigator.pop(context);
          Navigator.pop(context);
          isLoading = false;
          notifyListeners();
          commonWidgets.snackBar(value[1], context);
        }
      },
    );

    notifyListeners();
  }

  String getSvg(String inventoryCat) {
    switch (inventoryCat) {
      case 'Laptop':
        return "laptop";
      case 'Desktop':
        return 'pc';
      case 'Monitor':
        return 'monitor';
      case 'Keyboard':
        return 'keyboard';
      case 'Mouse':
        return 'mouse';
      case 'Headset':
        return 'headset';
      case 'Printer':
        return 'printer';
      case 'Scanner':
        return 'scanner';
      case 'Mobile Phone':
        return 'phone';
      case 'Tablet':
        return 'tablet';
      case 'Projector':
        return 'projector';
      case 'Networking Equipment':
        return 'networking';
      case 'Furniture':
        return 'furniture';
      case 'Stationery':
        return 'stationery';
      case 'Software License':
        return 'license';
      case 'External Hard Drive':
        return 'hard_drive';
      case 'Camera':
        return 'camera';
      case 'Power Supply':
        return 'powersupply';
      case 'Tools':
        return 'tools';
      default:
        return "others";
    }
  }

  ViewInventoryViewmodel(this.context) {
    viewInventoryWidget = ViewInventoryWidget();
  }

  void init() {
    getAllInventoryItem();
  }

  Future<void> getAllInventoryItem() async {
    try {
      isLoading = true;
      notifyListeners();

      await inventoryRepository
          .getAllInventory(GlobalizationCompany.company?.id ??
              GlobalizationEmployee.employee?.company_id ??
              "")
          .then(
        (value) {
          if (value[0] == true) {
            allinventories.clear();
            allinventories.addAll(value[1]);
            segregateCategories(allinventories);
            log(categoryMap.toString());
            notifyListeners();
          } else {
            commonWidgets.snackBar(value[1], context);
          }
          isLoading = false;
          notifyListeners();
        },
      );
    } catch (e) {
      log("[Get Inventory Item Function] $e");
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateInventoryItemStatus({
    required String id,
    required String status,
    required String reason,
    required BuildContext context,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      String performedBy = GlobalizationCompany.company?.id ??
          GlobalizationEmployee.employee?.id ??
          "";

      await inventoryRepository
          .updateInventoryStatus(id, status, reason, performedBy)
          .then((response) {
        if (response[0] == true) {
          // success
          commonWidgets.snackBar(
              "Inventory status updated successfully", context);

          // Optionally reload inventory list
          getAllInventoryItem();
        } else {
          // failed with known error
          commonWidgets.snackBar(response[1], context);
        }

        isLoading = false;
        notifyListeners();
      });
    } catch (e) {
      log("[Update Inventory Status Function] $e");
      isLoading = false;
      notifyListeners();
      commonWidgets.snackBar("Something went wrong", context);
    }
  }

  Future<void> onDelete(String id) async {
    if (id == "") return;
    try {
      isLoading = true;
      notifyListeners();

      await inventoryRepository.deleteInventory(id).then(
        (value) {
          if (value[0] == true) {
            // Navigator.pop(context);
            allinventories.removeWhere(
              (element) {
                return element.id == id;
              },
            );
            segregateCategories(allinventories);
            commonWidgets.successSnackBar("Product Deleted", context);
            isLoading = false;

            notifyListeners();
          }
        },
      );
    } catch (e) {
      log("[Delete Inventory Item] $e");
      isLoading = false;
      notifyListeners();
    }
  }
}
