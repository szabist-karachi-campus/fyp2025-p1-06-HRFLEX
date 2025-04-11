import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/Shifts.dart';
import 'package:hrflex/models/employee_attendance.dart';
import 'package:hrflex/repositories/attendance_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class ViewShiftsViewmodel extends BaseViewModel {
  List<Shift> shifts = [];

  final DateTime now = DateTime.now();
  bool isLoading = false;

  DateTime? selectedDate = DateTime.now();

  BuildContext context;

  ViewShiftsViewmodel(this.context);

  void onReady(List<Shift>? Allshifts) {
    shifts = Allshifts!;
    notifyListeners();
  }

  void showDialog(String shiftId, Widget child, double height, double width) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => Container(
        height: height * 0.32,
        child: Column(
          children: [
            Container(
              height: height * 0.25,
              padding: const EdgeInsets.only(top: 6.0),
              // The Bottom margin is provided to align the popup above the system
              // navigation bar.
              margin: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              // Provide a background color for the popup.
              color: CupertinoColors.systemBackground.resolveFrom(context),
              // Use a SafeArea widget to avoid system overlaps.
              child: SafeArea(top: false, child: child),
            ),
            Container(
              height: height * 0.07,
              width: width,
              child: CupertinoButton(
                color: Colors.white,
                child: CommonWidgets().text(
                    text: "Confirm",
                    fontSize: 16,
                    fontweight: FontWeight.normal,
                    color: Colors.black),
                onPressed: () {
                  startAttendaceFun(shiftId, selectedDate!);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> startAttendaceFun(String shiftId, DateTime startingDate) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    String? id = _prefs.getString("company_id");

    try {
      isLoading = true;
      notifyListeners();

      log(id!.toString());
      log(shiftId.toString());
      log(startingDate.toString());
      await AttendanceRepository()
          .startAttendance(id, shiftId, startingDate)
          .then(
        (value) {
          if (value == true) {
            log("successful");
            Navigator.pop(context);
            Navigator.pop(context);
            Navigator.pop(context);
            CommonWidgets().successSnackBar("Attendace Started", context);
          } else {
            log("failed");
            Navigator.pop(context);
            Navigator.pop(context);
            Navigator.pop(context);
          }
        },
      );
    } catch (e) {
      log("error $e");
    }
  }

  Future<void> getAllAttendance(String shift_id) async {
    try {
      isLoading = true;
      notifyListeners();
      await AttendanceRepository().getAllAttendanceRecord(shift_id).then(
        (value) {
          if (value[0] == 200) {
            final shift = EmployeeAttendance.fromJson(value[1]);
            log(shift.startedAt.toString());
            Navigator.pushNamed(context, "/view_record",
                arguments: {"EmployeeAttendance": shift});
            isLoading = false;
            notifyListeners();
          } else {
            CommonWidgets().snackBar("No Data Found", context);
            isLoading = false;
            notifyListeners();
          }
        },
      );
    } catch (e) {
      log(e.toString());
      isLoading = false;
      notifyListeners();
    }
  }
}
