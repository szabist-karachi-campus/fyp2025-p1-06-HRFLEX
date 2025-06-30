import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/Shifts.dart';
import 'package:hrflex/screens/Attendance/Company_Attendance/view_shifts/view_shifts_viewModel.dart';
import 'package:hrflex/screens/Attendance/Company_Attendance/view_shifts/view_shifts_widgets.dart';
import 'package:stacked/stacked.dart';

class ViewShiftsView extends StatelessWidget {
  List<Shift>? shifts;
  String? role;
  ViewShiftsView(this.role, this.shifts);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ViewShiftsViewmodel(context),
      onViewModelReady: (viewModel) => viewModel.onReady(shifts),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.white,
              appBar: PreferredSize(
                  preferredSize: Size(width, appBarHeight),
                  child: CommonWidgets().shadowAppBar(context, "Shifts")),
              body: Container(
                padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: Column(
                  children: [
                    ...List.generate(
                      viewModel.shifts.length,
                      (index) {
                        return InkWell(
                          onTap: () {
                            if (viewModel.shifts[index].isStarted == false) {
                              role == "hr"
                                  ? CommonWidgets().snackBar(
                                      "Attendence must be started by Comany First",
                                      context)
                                  : viewModel.showDialog(
                                      viewModel.shifts[index].id!,
                                      CupertinoDatePicker(
                                        onDateTimeChanged: (value) {
                                          viewModel.selectedDate = value;
                                        },
                                        initialDateTime: DateTime.now(),
                                        use24hFormat: true,
                                        showDayOfWeek: true,
                                        mode: CupertinoDatePickerMode.date,
                                        minimumYear: viewModel.now.year,
                                        minimumDate: DateTime(
                                            viewModel.now.year,
                                            viewModel.now.month,
                                            viewModel.now.day),
                                      ),
                                      height,
                                      width,
                                    );
                            } else {
                              viewModel.getAllAttendance(
                                  viewModel.shifts[index].id!);
                            }
                          },
                          child: ViewShiftsWidgets().shiftWidget(
                            context,
                            height,
                            width,
                            viewModel.shifts[index],
                          ),
                        );
                      },
                    )
                  ],
                ),
              ),
            ),
            viewModel.isLoading == true
                ? CommonWidgets().loadingAnimation(height + appBarHeight, width)
                : Container()
          ],
        );
      },
    );
  }
}
