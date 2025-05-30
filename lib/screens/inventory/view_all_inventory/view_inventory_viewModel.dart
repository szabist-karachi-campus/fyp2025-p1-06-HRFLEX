// ignore_for_file: constant_pattern_never_matches_value_type

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/inventory.dart';
import 'package:hrflex/repositories/inventory_repository.dart';
import 'package:hrflex/screens/inventory/view_all_inventory/view_inventory_widget.dart';
import 'package:stacked/stacked.dart';

class ViewInventoryViewmodel extends BaseViewModel {
  bool isLoading = false;
  String currSVG = "";
  CommonWidgets commonWidgets = CommonWidgets();
  ViewInventoryWidget? viewInventoryWidget;
  List<Inventory> allinventories = [];
  BuildContext context;
  List<String> inventoryCategory = [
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

      await InventoryRepository()
          .getAllInventory(GlobalizationCompany.company?.id ??
              GlobalizationEmployee.employee?.company_id ??
              "")
          .then(
        (value) {
          if (value[0] == true) {
            allinventories.addAll(value[1]);
            log("[View Inventory Data] ${allinventories[0].category}");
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
}
