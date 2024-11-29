import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/inital_setup/manual_location/widgets.dart';

class Shiftwidget extends StatefulWidget {
  TextEditingController siftText = TextEditingController();
  Shiftwidget({super.key, required this.siftText});

  @override
  State<Shiftwidget> createState() => _ShiftwidgetState();
}

class _ShiftwidgetState extends State<Shiftwidget> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      height: height * 0.34,
      child: Column(
        children: [
          CommonWidgets().text(
              text: "Company Shift",
              fontSize: 18,
              fontweight: FontWeight.w600,
              color: primaryLinear2),
          Divider(
            color: Colors.grey.shade300,
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              LocationDetailWidgets().shiftClock(
                height,
                width,
                "clock-in",
                "Clock In",
                () async {
                  final pickedTime = await showTimePicker(
                      context: context, initialTime: TimeOfDay.now());

                  final Time = pickedTime!.format(context).toString();
                  log(Time);
                  // viewModel.clockIn = Time;
                  // viewModel.notifyListeners();
                },
              ),
              LocationDetailWidgets().shiftClock(
                height,
                width,
                "clock-out",
                "clock Out",
                () async {
                  final pickedTime = await showTimePicker(
                      context: context, initialTime: TimeOfDay.now());

                  final Time = pickedTime!.format(context).toString();
                  log(Time);
                  // viewModel.clockOut = Time;
                  // viewModel.notifyListeners();
                },
              ),
            ],
          ),
          SizedBox(height: 15),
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
                  controller: TextEditingController(),
                  hintText: "E.g Day, Night, Evening",
                  keyboardType: TextInputType.streetAddress,
                  verticalPadding: 12),
            ],
          ),
          SizedBox(height: 20),
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () async {},
            child: Container(
              height: height * 0.05,
              width: width * 0.2,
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
    );
  }
}
