import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/viewAttendance.dart';
import 'package:hrflex/repositories/attendance_repository.dart';
import 'package:hrflex/screens/Attendance/Company_Attendance/view_attendace_Record/view_attendance_record_widgets.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class ViewAttendaceRecordViewmodel extends BaseViewModel {
  late BuildContext context;
  bool isLoading = false;

  List<ViewAttendance> records = [];
  late ViewAttendanceRecordWidgets viewAttendanceRecordWidgets;

  ViewAttendaceRecordViewmodel(
      BuildContext contextt, String shiftId, String focusDate) {
    viewAttendanceRecordWidgets = ViewAttendanceRecordWidgets();
    context = contextt;

    getRecords(
      shiftId,
      focusDate,
    );
  }

  String formatUtcToLocalTime(String utcTime) {
    try {
      if (utcTime == "" || utcTime == null) {
        return "--/--";
      }
      DateTime dateTime =
          DateTime.parse(utcTime).toLocal(); // Convert to local time
      return DateFormat('h:mm a').format(dateTime); // Format as "8:00 AM"
    } catch (e) {
      return "Invalid Date"; // Handle errors
    }
  }

  Future<void> getRecords(String shiftId, String date) async {
    try {
      isLoading = true;
      notifyListeners();

      await AttendanceRepository().getAllRecordByDate(shiftId, date).then(
        (value) {
          if (value[0] == true) {
            records = value[1];
          } else {
            CommonWidgets().snackBar(value[0], context);
          }
          isLoading = false;
          notifyListeners();
        },
      );
    } catch (e) {
      log("error: $e");
      isLoading = false;
      notifyListeners();
    }
  }

  void getReport(DateTime date) async {
    try {
      isLoading = true;
      notifyListeners();
      await AttendanceRepository().downloadAndOpenAttendancePDF(
          companyId: GlobalizationCompany.company?.id ??
              GlobalizationEmployee.employee?.company_id ??
              "",
          date: DateFormat("yyyy-MM-dd").format(date));
      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      notifyListeners();
      log("error $e");
      CommonWidgets().snackBar("Something went wrong!", context);
    }
  }
}
