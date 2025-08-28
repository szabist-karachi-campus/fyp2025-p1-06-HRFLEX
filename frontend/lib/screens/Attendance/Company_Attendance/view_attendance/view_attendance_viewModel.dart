import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/location.dart';
import 'package:hrflex/repositories/attendance_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class ViewAttendanceViewmodel extends BaseViewModel {
  List<Location> allLocations = [];
  bool isLoading = false;

  Future<void> onReady(BuildContext context) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    try {
      isLoading = true;
      notifyListeners();
      await AttendanceRepository()
          .getlocations(GlobalizationCompany.company?.id ??
              GlobalizationEmployee.employee?.company_id ??
              "null")
          .then(
        (value) {
          if (value[1] == true) {
            log(value[0].toString());
            allLocations.addAll(value[0]);
            isLoading = false;
            notifyListeners();
          } else if (value[1] == false) {
            CommonWidgets().snackBar(value[0], context);
          }
        },
      );
    } catch (e) {
      isLoading = false;
      notifyListeners();
      CommonWidgets().snackBar("Internal Server Error", context);
      log(e.toString());
    }
  }
}
