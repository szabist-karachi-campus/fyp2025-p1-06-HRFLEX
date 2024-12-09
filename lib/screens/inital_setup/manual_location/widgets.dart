import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/Shifts.dart';

class LocationDetailWidgets {
  Widget chip(double height, double width, int distance, bool isSelcted) {
    return Container(
      height: 35,
      decoration: BoxDecoration(
        border: Border.all(color: primaryLinear2),
        color: isSelcted != true ? Colors.white : primaryLinear2,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.035, vertical: height * 0.007),
        child: CommonWidgets().text(
            text: "$distance meters",
            fontSize: 14,
            fontweight: FontWeight.w600,
            color: isSelcted != true ? primaryLinear2 : Colors.white),
      ),
    );
  }

  Widget shiftClock(
    double height,
    double width,
    String svg,
    String text,
    VoidCallback fun,
  ) {
    return InkWell(
      onTap: fun,
      child: Container(
        height: height * 0.07,
        width: width * 0.35,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
            boxShadow: [CommonWidgets().shadowBorder()]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Center(
                child: CommonWidgets().text(
                    text: text,
                    fontSize: 12,
                    fontweight: FontWeight.w600,
                    color: Colors.black)),
            SvgPicture.asset("assets/svg/$svg.svg")
          ],
        ),
      ),
    );
  }

  Widget shiftWidget(BuildContext context, double height, double width,
      Shift shift, VoidCallback deleteFun) {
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
                    InkWell(
                      onTap: deleteFun,
                      child: Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                    )
                  ],
                ),
              ),
              CommonWidgets().text(
                  text:
                      "${TimeOfDay(hour: shift.startAt.hour, minute: shift.startAt.minute).format(context)} - ${TimeOfDay(hour: shift.endAt.hour, minute: shift.endAt.minute).format(context)}",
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
                            "${TimeOfDay(hour: shift.breakStartAt.hour, minute: shift.breakStartAt.minute).format(context)} - ${TimeOfDay(hour: shift.breakEndAt.hour, minute: shift.breakEndAt.minute).format(context)}",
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
