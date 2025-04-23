import 'dart:developer';

import 'package:flutter/material.dart';

import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/employee_attendance.dart';
import 'package:hrflex/repositories/attendance_repository.dart';
import 'package:hrflex/screens/Attendance/Company_Attendance/view_attendace_Record/view_attendace_record_viewModel.dart';
import 'package:hrflex/screens/Attendance/Company_Attendance/view_attendace_Record/view_attendance_record_widgets.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

// ignore: must_be_immutable
class ViewAttedanceRecordView extends StatelessWidget {
  EmployeeAttendance employeeAttendance;

  ViewAttedanceRecordView(this.employeeAttendance);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    DateTime? dateTime = employeeAttendance.startedAt;
    DateTime focusDate = DateTime.now();

    CommonWidgets commonWidgets = CommonWidgets();
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ViewAttendaceRecordViewmodel(
          context, employeeAttendance.shiftId, focusDate.toIso8601String()),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                backgroundColor: Colors.white,
                elevation: 15,
                shadowColor: Colors.grey.withOpacity(0.1),
                surfaceTintColor: Colors.white,
                title: const Text(
                  "Records",
                  style: TextStyle(
                      color: primaryLinear2,
                      fontFamily: "Urbanist",
                      fontWeight: FontWeight.w700,
                      fontSize: 24),
                ),
                bottom: PreferredSize(
                  preferredSize: Size(double.infinity, height * 0.15),
                  child: Container(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: EasyInfiniteDateTimeLine(
                      firstDate: dateTime!,
                      lastDate: DateTime.now(),
                      focusDate: focusDate,
                      showTimelineHeader: true,
                      dayProps: EasyDayProps(
                        width: 50,
                        height: height * 0.09,
                        dayStructure: DayStructure.monthDayNumDayStr,
                        inactiveDayStyle: DayStyle(
                            dayNumStyle: viewModel.viewAttendanceRecordWidgets
                                .textStyle(
                                    const Color.fromRGBO(190, 194, 206, 1.0),
                                    17),
                            dayStrStyle: viewModel.viewAttendanceRecordWidgets
                                .textStyle(
                                    const Color.fromRGBO(190, 194, 206, 1.0),
                                    12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: const Color.fromRGBO(247, 248, 250, 1),
                            )),
                        activeDayStyle: DayStyle(
                            monthStrStyle: viewModel.viewAttendanceRecordWidgets
                                .textStyle(
                                    const Color.fromRGBO(59, 58, 126, 1), 12),
                            dayNumStyle: viewModel.viewAttendanceRecordWidgets
                                .textStyle(
                                    const Color.fromRGBO(59, 58, 126, 1), 12),
                            dayStrStyle: viewModel.viewAttendanceRecordWidgets
                                .textStyle(
                                    const Color.fromRGBO(59, 58, 126, 1), 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: const Color.fromRGBO(247, 248, 250, 1),
                              border: Border.all(
                                width: 1.5,
                                color: const Color.fromRGBO(59, 58, 126, 1),
                              ),
                            )),
                        todayStyle: DayStyle(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromRGBO(247, 248, 250, 1),
                            border: Border.all(
                              width: 1.5,
                              color: Colors.transparent,
                            ),
                          ),
                        ),
                      ),
                      onDateChange: (date) async {
                        focusDate = date;
                        viewModel.getRecords(
                            employeeAttendance.shiftId, date.toIso8601String());
                      },
                    ),
                  ),
                ),
              ),
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    ...List.generate(
                      viewModel.records.length,
                      (index) {
                        return viewModel.viewAttendanceRecordWidgets.Record(
                          height,
                          width,
                          viewModel.records[index].employeeId.employeeName,
                          viewModel.records[index].employeeId.designation,
                          viewModel.records[index].profileImage,
                          viewModel.formatUtcToLocalTime(
                              viewModel.records[index].checkIn ?? ""),
                          viewModel.formatUtcToLocalTime(
                              viewModel.records[index].checkOut ?? ""),
                          viewModel.records[index].totalBreakTime,
                          viewModel.records[index].status,
                        );
                      },
                    ),
                    viewModel.records.isEmpty
                        ? Center(
                            child: CommonWidgets().italicText(
                                text: "No Records!",
                                fontSize: 16,
                                fontweight: FontWeight.w500,
                                color: Colors.grey),
                          )
                        : Container(),
                  ],
                ),
              ),
              floatingActionButton: FloatingActionButton(
                child: Icon(
                  Icons.download,
                  color: primaryLinear2,
                ),
                backgroundColor: Colors.white,
                onPressed: () {
                  viewModel.getReport(focusDate);
                },
              ),
            ),
            if (viewModel.isLoading == true)
              CommonWidgets().loadingAnimation(height, width),
          ],
        );
      },
    );
  }
}
