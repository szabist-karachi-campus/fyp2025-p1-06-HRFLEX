import 'dart:async';
import 'dart:developer';
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/models/attendace_record.dart';
import 'package:hrflex/models/task.dart';
import 'package:hrflex/repositories/attendance_repository.dart';
import 'package:hrflex/repositories/task_repository.dart';
import 'package:hrflex/screens/employee/employee.dart';
import 'package:hrflex/services/local_notification_service.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:hrflex/services/websocket_service.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class DashboardEmployeeViewmodel extends BaseViewModel {
  late StreamController<String> timeController;
  bool isLoading = false;

  List<Task> tasks = [];

  late BuildContext context;

  bool isExpanded = false;
  AttendanceRecord? attendaceRec;
  String? clockinTime = "--/--";
  String? clockoutTime = "--/--";
  String? totalbreak;
  bool isAttendaceOpen = false;
  bool onBreak = false;

  bool isloading = false;
  bool isTaskLoading = false;

  DashboardEmployeeViewmodel(this.context);

  Future<void> onready() async {
    getEmpAllTask();
    isOpen();
    getAttendace();

    timeController = StreamController<String>();
    _emitCurrentTime();

    // Update time every minute.
    Timer.periodic(Duration(minutes: 1), (_) {
      _emitCurrentTime();
    });
    await NotificationService().fetchNotifications();

    notifyListeners();
  }

  Future<void> getEmpAllTask() async {
    isTaskLoading = true;
    notifyListeners();
    Empoloyee emp = await LocalizationServices().getEmployee();
    await TaskRepository().getEmpTask(emp.id ?? "", emp.company_id).then(
      (value) {
        if (value[0] == true) {
          isTaskLoading = false;
          notifyListeners();
          tasks = value[1];
          notifyListeners();
        } else {
          isTaskLoading = false;
          notifyListeners();
          CommonWidgets().snackBar(value[0], context);
        }
      },
    );
  }

  String getGreetingMessage() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return 'Good Morning';
    } else if (hour >= 12 && hour < 18) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  void _emitCurrentTime() {
    final now = DateTime.now();
    final hours =
        now.hour % 12 == 0 ? 12 : now.hour % 12; // Convert to 12-hour format.
    final minutes =
        now.minute.toString().padLeft(2, '0'); // Ensure two digits for minutes.
    final period = now.hour >= 12 ? 'PM' : 'AM';

    timeController.add('$hours:$minutes $period'); // Emit the formatted time.
  }

  String getCurrentDate() {
    DateFormat dateFormat = DateFormat('EEEE, MMM d');
    DateTime now = DateTime.now();

    return dateFormat.format(now);
  }

  Future<void> isOpen() async {
    try {
      await AttendanceRepository()
          .isAttendanceStarted(GlobalizationEmployee.employee!.company_id,
              GlobalizationEmployee.employee!.assignedShiftId)
          .then(
        (value) {
          if (value == true) {
            isAttendaceOpen = value;
            notifyListeners();
          }
        },
      );
    } catch (e) {
      log(e.toString());
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    timeController.close();
  }

  Future<void> clickClockIn(
      String employeeId,
      String companyId,
      String locationId,
      String shiftId,
      String latitude,
      String longitude,
      String checkInTime,
      BuildContext context) async {
    try {
      isloading = true;
      notifyListeners();
      await AttendanceRepository()
          .clockIn(employeeId, companyId, locationId, shiftId, latitude,
              longitude, checkInTime)
          .then(
        (value) {
          if (value[0] == true) {
            log(value[1].toString());
            isExpanded = true;
            attendaceRec = AttendanceRecord.fromJson(value[1]);
            clockinTime = formatUtcToLocalTime(attendaceRec?.checkIn ?? "");
            clockoutTime = formatUtcToLocalTime(attendaceRec?.checkOut ?? "");

            isloading = false;
            notifyListeners();
          } else if (value[1] == "You are out of range") {
            CommonWidgets().snackBar(value[1], context);
            isloading = false;
            notifyListeners();
          } else {
            isloading = false;
            notifyListeners();
            CommonWidgets().snackBar(value[1], context);
          }
        },
      );
    } catch (e) {
      isloading = false;
      notifyListeners();
      log(e.toString());
    }
  }

  Future<void> clickClockOut(BuildContext context) async {
    try {
      isloading = true;
      notifyListeners();

      await AttendanceRepository()
          .clockOut(GlobalizationEmployee.employee?.id ?? "",
              DateTime.now().toIso8601String())
          .then(
        (value) {
          if (value == true) {
            isExpanded = false;
            clockinTime = "--/--";
            clockoutTime = "--/--";
            isloading = false;
            notifyListeners();
          } else {
            CommonWidgets().snackBar(value, context);
            isloading = false;
            notifyListeners();
          }
        },
      );
      isloading = false;
      notifyListeners();
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> getAttendace() async {
    try {
      isloading = true;
      notifyListeners();
      await AttendanceRepository()
          .getAttendanceRecord(GlobalizationEmployee.employee?.id ?? "")
          .then(
        (value) {
          if (value == 404) {
            isExpanded = false;
            isloading = false;
            notifyListeners();
          } else {
            attendaceRec = AttendanceRecord.fromJson(value);
            clockinTime = formatUtcToLocalTime(attendaceRec?.checkIn ?? "");
            clockoutTime = formatUtcToLocalTime(attendaceRec?.checkOut ?? "");
            if (clockinTime != "--/--" && clockoutTime != "--/--") {
              isExpanded = false;
              clockinTime = "--/--";
              clockoutTime = "--/--";
            } else if (clockinTime != "--/--") {
              isExpanded = true;
            } else {
              isExpanded = false;
            }
            isloading = false;
            notifyListeners();
          }
        },
      );
    } catch (e) {
      isloading = false;
      notifyListeners();
      log(e.toString());
    }
  }

  Future<void> break_in(BuildContext context) async {
    CommonWidgets commonWidgets = CommonWidgets();
    try {
      isloading = true;
      notifyListeners();
      await AttendanceRepository()
          .break_start(GlobalizationEmployee.employee?.id ?? "",
              DateTime.now().toIso8601String())
          .then(
        (value) {
          if (value == true) {
            onBreak = true;
            commonWidgets.successSnackBar("Break Started", context);
            isloading = false;
            notifyListeners();
          } else {
            isloading = false;
            notifyListeners();
            commonWidgets.snackBar(value, context);
          }
        },
      );
    } catch (e) {
      commonWidgets.snackBar("Server Error!", context);
      isloading = false;
      notifyListeners();
    }
  }

  Future<void> break_out(BuildContext context) async {
    CommonWidgets commonWidgets = CommonWidgets();
    isloading = true;
    notifyListeners();
    try {
      await AttendanceRepository()
          .break_end(GlobalizationEmployee.employee?.id ?? "",
              DateTime.now().toIso8601String())
          .then(
        (value) {
          if (value[0] == true) {
            onBreak = false;
            isloading = false;
            totalbreak = value[1];
            notifyListeners();
          } else {
            isloading = false;
            notifyListeners();
            commonWidgets.snackBar(value[0], context);
          }
        },
      );
    } catch (e) {
      commonWidgets.snackBar("Server Error!", context);
      isloading = false;
      notifyListeners();
    }
  }

  String formatUtcToLocalTime(String utcTime) {
    try {
      if (utcTime == "") {
        return "--/--";
      }
      DateTime dateTime =
          DateTime.parse(utcTime).toLocal(); // Convert to local time
      return DateFormat('h:mm a').format(dateTime); // Format as "8:00 AM"
    } catch (e) {
      return "Invalid Date"; // Handle errors
    }
  }

  void deleteTask(taskId) async {
    isLoading = true;
    notifyListeners();
    try {
      await TaskRepository().deleteTask(taskId).then(
        (value) {
          if (value == true) {
            isLoading = false;
            notifyListeners();
            getEmpAllTask();
            CommonWidgets().successSnackBar('Successfully Delete', context);
          } else {
            isLoading = false;
            notifyListeners();
            getEmpAllTask();
            CommonWidgets().snackBar(value, context);
          }
        },
      );
    } catch (e) {
      isLoading = false;
      notifyListeners();
      CommonWidgets().snackBar("Somthing went Wrong", context);
    }
  }

  Future<Position> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    // Check permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied.');
    }

    // Get the current location
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.best,
    );
  }
}
