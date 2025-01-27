import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';

import '../../../common/apptheme.dart';

class AllLeavesWidget {
  Widget LeaveWidget(
      double width, double height, String date, String email, String status) {
    return Column(
      children: [
        Container(
          width: width,
          height: height * 0.1,
          margin: EdgeInsets.only(top: height * 0.02),
          decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [CommonWidgets().shadowBorder()],
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8), topRight: Radius.circular(8))),
          child: Row(
            children: [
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
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {},
              child: Container(
                height: height * 0.05,
                width: width * 0.42,
                decoration: const BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(8),
                        bottomLeft: Radius.circular(8))),
                child: Center(
                  child: CommonWidgets().text(
                      text: "Approved",
                      fontSize: 16,
                      fontweight: FontWeight.w500,
                      color: Colors.white),
                ),
              ),
            ),
            InkWell(
              onTap: () {},
              child: Container(
                height: height * 0.05,
                width: width * 0.42,
                decoration: const BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(8),
                        bottomLeft: Radius.circular(8))),
                child: Center(
                  child: CommonWidgets().text(
                      text: "Rejected",
                      fontSize: 16,
                      fontweight: FontWeight.w500,
                      color: Colors.white),
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}
