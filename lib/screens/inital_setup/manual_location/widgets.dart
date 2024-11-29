import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';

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
        width: width * 0.28,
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
}
