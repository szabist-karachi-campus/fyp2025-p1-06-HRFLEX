import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/models/Shifts.dart';
import 'package:stacked/stacked.dart';

class ShiftAddViewmodel extends BaseViewModel {
  TextEditingController shiftTitle = TextEditingController();

  TimeOfDay? clockIN;
  TimeOfDay? clockOUT;
  TimeOfDay? STRTime;
  TimeOfDay? ENDTime;
  Shift? shift;

  ShiftAddViewmodel() {
    if (kDebugMode) {
      shiftTitle.text = "Day";
    }
  }

  Future<TimeOfDay> addTime(BuildContext context) async {
    final pickedTime =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());
    return pickedTime!;
  }

  String calculateTimeDifference({
    required TimeOfDay startTime,
    required TimeOfDay endTime,
  }) {
    // Convert TimeOfDay to total minutes
    int startMinutes = startTime.hour * 60 + startTime.minute;
    int endMinutes = endTime.hour * 60 + endTime.minute;

    // Handle cases where endTime is on the next day
    if (endMinutes < startMinutes) {
      endMinutes += 24 * 60; // Add 24 hours in minutes
    }

    // Calculate the difference in minutes
    int differenceInMinutes = endMinutes - startMinutes;

    // Determine the best format to display the difference
    if (differenceInMinutes >= 60) {
      int hours = differenceInMinutes ~/ 60;
      int minutes = differenceInMinutes % 60;
      return minutes > 0 ? '$hours hours and $minutes minutes' : '$hours hours';
    } else {
      return '$differenceInMinutes minutes';
    }
  }

  dynamic fun() {
    if (shiftTitle.text == "") {
      return "Please Enter Title";
    } else if (clockIN == null || clockOUT == null) {
      return "Please Enter shift timing";
    } else if (STRTime == null || ENDTime == null) {
      return "Please Enter break timing";
    } else {
      final totalWorkingHours =
          calculateTimeDifference(startTime: clockIN!, endTime: clockOUT!);

      final totalBreakTime =
          calculateTimeDifference(startTime: STRTime!, endTime: ENDTime!);

      log(totalWorkingHours);

      DateTime clock_In = DateTime(1970, 1, 1, clockIN!.hour, clockIN!.minute);
      DateTime clock_Out =
          DateTime(1970, 1, 1, clockOUT!.hour, clockOUT!.minute);
      DateTime break_In = DateTime(1970, 1, 1, STRTime!.hour, STRTime!.minute);
      DateTime break_Out = DateTime(1970, 1, 1, ENDTime!.hour, ENDTime!.minute);

      // log(clock_In.toString());
      // log(clock_Out.toString());
      // log(break_In.toString());
      // log(break_Out.toString());

      shift = Shift(
          shiftTitle: shiftTitle.text,
          startAt: clock_In,
          endAt: clock_Out,
          breakStartAt: break_In,
          breakEndAt: break_Out,
          totalWorkingHours: totalWorkingHours,
          totalBreakTime: totalBreakTime,
          isStarted: false);
      return true;
    }
  }
}
