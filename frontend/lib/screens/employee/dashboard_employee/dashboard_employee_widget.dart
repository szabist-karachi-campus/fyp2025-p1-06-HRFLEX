import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/common_widgets.dart';

class DashboardEmployeeWidget {
  Widget statusWidget(double height,String time,String icon,String subtitle) {
    return Column(
      children: [
        SvgPicture.asset(
          "assets/svg/$icon.svg",
          height: height * 0.035,
        ),
        CommonWidgets().text(
            text: time,
            fontSize: 12,
            fontweight: FontWeight.w600,
            color: Colors.black),
        CommonWidgets().text(
            text: subtitle,
            fontSize: 10,
            fontweight: FontWeight.w600,
            color: Colors.grey.shade400),
      ],
    );
  }
}
