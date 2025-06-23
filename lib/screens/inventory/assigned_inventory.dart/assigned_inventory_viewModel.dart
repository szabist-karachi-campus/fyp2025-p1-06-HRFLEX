import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/inventory.dart';
import 'package:hrflex/repositories/inventory_repository.dart';
import 'package:stacked/stacked.dart';

class AssignedInventoryViewmodel extends BaseViewModel {
  List<Inventory> assignedInventories = [];
  bool isLoading = false;
  String errorMessage = '';
  CommonWidgets? commonWidgets;
  BuildContext context;

  AssignedInventoryViewmodel(this.context) {
    commonWidgets = CommonWidgets();
  }

  Future<void> fetchAssignedInventoriesByEmployee() async {
    try {
      final employeeId = GlobalizationEmployee.employee?.id ?? "";
      final companyId = GlobalizationEmployee.employee?.company_id ?? "";
      isLoading = true;
      notifyListeners();

      if (employeeId == "" || companyId == "") {
        isLoading = false;
        notifyListeners();
        commonWidgets?.snackBar("Somthing went wrong!", context);
        return;
      }

      await InventoryRepository()
          .getAssignedInventoriesByEmployee(
        employeeId: employeeId,
        companyId: companyId,
      )
          .then(
        (value) {
          if (value[0] == true) {
            assignedInventories =
                (value[1] as List).map((e) => Inventory.fromJson(e)).toList();

            log("[Assigned Inventory] ${assignedInventories.length.toString()}");
          } else {
            assignedInventories = [];
            commonWidgets?.snackBar(value[1], context);
          }
        },
      );

      isLoading = false;
      notifyListeners();
    } catch (err) {
      isLoading = false;
      notifyListeners();
      commonWidgets?.snackBar("Somthing went wrong!", context);
    }
  }
}
