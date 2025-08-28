import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/Shifts.dart';

class ViewShiftsWidgets {
  Widget shiftWidget(
      BuildContext context, double height, double width, Shift shift) {
    return Container(
      height: height * 0.1,
      width: width,
      margin: EdgeInsets.only(top: height * 0.02),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [CommonWidgets().shadowBorder()]),
      child: Row(
        children: [
          const SizedBox(width: 10),
          Container(
            height: height * 0.08,
            width: 8,
            decoration: BoxDecoration(
                color: Colors.amber, borderRadius: BorderRadius.circular(8)),
          ),
          const SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: (width * 0.78),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonWidgets().text(
                        text: shift.shiftTitle,
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: Colors.black),
                  ],
                ),
              ),
              CommonWidgets().text(
                  text:
                      "${TimeOfDay(hour: shift.startAt.toLocal().hour, minute: shift.startAt.toLocal().minute).format(context)} - ${TimeOfDay(hour: shift.endAt.toLocal().hour, minute: shift.endAt.toLocal().minute).format(context)}",
                  fontSize: 14,
                  fontweight: FontWeight.w500,
                  color: Colors.grey),
              Container(
                width: (width * 0.78),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonWidgets().text(
                        text: "${shift.totalBreakTime} break",
                        fontSize: 12,
                        fontweight: FontWeight.w500,
                        color: Colors.black54),
                    CommonWidgets().text(
                        text:
                            "${TimeOfDay(hour: shift.breakStartAt.toLocal().hour, minute: shift.breakStartAt.toLocal().minute).format(context)} - ${TimeOfDay(hour: shift.breakEndAt.toLocal().hour, minute: shift.breakEndAt.toLocal().minute).format(context)}",
                        fontSize: 12,
                        fontweight: FontWeight.w600,
                        color: Colors.grey),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
