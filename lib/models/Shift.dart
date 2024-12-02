import 'package:flutter/material.dart';

class Shift {
  String title;
  TimeOfDay shiftStartTime;
  TimeOfDay shiftEndTime;
  TimeOfDay breakStart;
  TimeOfDay breakEnd;
  String totolWorkingHours;
  String totalBreakTime;

  Shift(this.title, this.shiftStartTime, this.shiftEndTime, this.breakStart,
      this.breakEnd, this.totolWorkingHours, this.totalBreakTime);
}
