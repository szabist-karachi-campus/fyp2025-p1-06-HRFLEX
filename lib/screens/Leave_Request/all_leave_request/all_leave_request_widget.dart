import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';

class AllLeaveRequestWidget {
  Widget LeaveWidget(
      double width, double height, String date, String email, String status) {
    return Container(
      width: width,
      height: height * 0.1,
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [CommonWidgets().shadowBorder()],
          borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          Container(
            width: width * 0.05,
            decoration: const BoxDecoration(
                color: primaryLinear2,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    bottomLeft: Radius.circular(8))),
          ),
          SizedBox(width: width * 0.02),
          Container(
            width: width * 0.6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonWidgets().text(
                  text: "Leave Request",
                  fontSize: 18,
                  fontweight: FontWeight.w600,
                  color: Colors.black,
                ),
                CommonWidgets().text(
                  text: "Applied at: $date",
                  fontSize: 14,
                  fontweight: FontWeight.w500,
                  color: Colors.black,
                ),
                CommonWidgets().text(
                  text: email,
                  fontSize: 14,
                  fontweight: FontWeight.w500,
                  color: Colors.black,
                ),
              ],
            ),
          ),
          Container(
            width: width * 0.18,
            height: height * 0.03,
            decoration: BoxDecoration(
              color: lowColor.withOpacity(0.24),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Center(
              child: CommonWidgets().text(
                  text: status,
                  fontSize: 12,
                  fontweight: FontWeight.w500,
                  color: lowColor),
            ),
          )
        ],
      ),
    );
  }
}
