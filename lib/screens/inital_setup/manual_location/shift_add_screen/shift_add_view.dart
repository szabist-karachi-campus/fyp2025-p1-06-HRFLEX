import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/inital_setup/manual_location/shift_add_screen/shift_add_viewModel.dart';
import 'package:hrflex/screens/inital_setup/manual_location/widgets.dart';
import 'package:stacked/stacked.dart';

class ShiftAddView extends StatelessWidget {
  const ShiftAddView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ShiftAddViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: width * 0.06),
              padding: EdgeInsets.symmetric(horizontal: width * 0.06),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(16)),
              height: height * 0.55,
              child: Column(
                children: [
                  SizedBox(height: height * 0.012),
                  CommonWidgets().text(
                      text: "Company Shift",
                      fontSize: 22,
                      fontweight: FontWeight.w600,
                      color: primaryLinear2),
                  Divider(
                    color: Colors.grey.shade300,
                  ),
                  SizedBox(height: height * 0.012),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonWidgets().text(
                          text: "Shift Title",
                          fontSize: 14,
                          fontweight: FontWeight.w600,
                          color: Colors.black),
                      SizedBox(height: 6),
                      CommonWidgets().Input(
                          icon: "",
                          height: height,
                          width: width,
                          fun: (p0) {},
                          controller: viewModel.shiftTitle,
                          hintText: "E.g Day, Night, Evening",
                          keyboardType: TextInputType.streetAddress,
                          verticalPadding: 12),
                    ],
                  ),
                  SizedBox(height: height * 0.012),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonWidgets().text(
                          text: "Shift Timing",
                          fontSize: 14,
                          fontweight: FontWeight.w600,
                          color: Colors.black),
                      SizedBox(height: height * 0.006),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          LocationDetailWidgets().shiftClock(
                            height,
                            width,
                            "clock-in",
                            viewModel.clockIN?.format(context) ?? "Clock In",
                            () async {
                              viewModel.clockIN =
                                  await viewModel.addTime(context);
                              viewModel.notifyListeners();
                            },
                          ),
                          LocationDetailWidgets().shiftClock(
                            height,
                            width,
                            "clock-out",
                            viewModel.clockOUT?.format(context) ?? "Clock Out",
                            () async {
                              viewModel.clockOUT =
                                  await viewModel.addTime(context);
                              viewModel.notifyListeners();
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.006),
                  Divider(color: Colors.grey.shade300),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonWidgets().text(
                          text: "Break Timing",
                          fontSize: 14,
                          fontweight: FontWeight.w600,
                          color: Colors.black),
                      SizedBox(height: height * 0.006),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          LocationDetailWidgets().shiftClock(
                            height,
                            width,
                            "clock-in",
                            viewModel.STRTime?.format(context) ?? "Start Time",
                            () async {
                              viewModel.STRTime =
                                  await viewModel.addTime(context);
                              viewModel.notifyListeners();
                            },
                          ),
                          LocationDetailWidgets().shiftClock(
                            height,
                            width,
                            "clock-out",
                            viewModel.ENDTime?.format(context) ?? "End Time",
                            () async {
                              viewModel.ENDTime =
                                  await viewModel.addTime(context);
                              viewModel.notifyListeners();
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      final value = viewModel.fun();
                      if (value == true) {
                        log(value.toString());
                        Navigator.of(context).pop(viewModel.shift);
                      } else {
                        CommonWidgets().snackBar(value, context);
                      }
                    },
                    child: Container(
                      height: height * 0.05,
                      width: width,
                      margin: EdgeInsets.symmetric(vertical: height * 0.03),
                      decoration: BoxDecoration(
                          color: primaryLinear1,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [CommonWidgets().shadowBorder()]),
                      child: Center(
                        child: CommonWidgets().text(
                            text: "Add",
                            fontSize: 14,
                            fontweight: FontWeight.w500,
                            color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
