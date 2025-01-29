import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';

class DashboardWidget {
  Widget appBarActionIcon(double height, String svg) {
    return Container(
      height: 40,
      width: 40,
      margin: EdgeInsets.only(left: 80),
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          border:
              Border.all(width: 1, color: Color.fromRGBO(238, 238, 238, 1))),
      child: Container(
        padding: EdgeInsets.all(height * 0.008),
        child: SvgPicture.asset(
          "assets/svg/$svg.svg",
        ),
      ),
    );
  }

  Widget dashBoardContiner(
      double height, double width, String title, String total, String svg) {
    return Container(
      height: height * 0.18,
      width: width * 0.42,
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
            blurRadius: 8,
            offset: const Offset(0.5, 0.5),
            spreadRadius: 2,
            color: Colors.grey.shade400),
      ], color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Container(
        margin: EdgeInsets.only(
            left: height * 0.015,
            right: height * 0.015,
            top: height * 0.015,
            bottom: height * 0.009),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: height * 0.055,
                  width: height * 0.055,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                          colors: [primaryLinear1, primaryLinear2],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter)),
                  child: Container(
                    margin: EdgeInsets.all(height * 0.01),
                    child: SvgPicture.asset(
                      "assets/svg/$svg.svg",
                    ),
                  ),
                ),
                Container(
                  height: height * 0.055,
                  width: height * 0.055,
                  padding: EdgeInsets.all(height * 0.017),
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color.fromRGBO(230, 230, 231, 1)),
                  child: SvgPicture.asset(
                    "assets/svg/arrow.svg",
                  ),
                ),
              ],
            ),
            const Spacer(),
            CommonWidgets().text(
                text: title,
                fontSize: 14,
                fontweight: FontWeight.w600,
                color: Colors.black),
            CommonWidgets().text(
                text: total,
                fontSize: 30,
                fontweight: FontWeight.w600,
                color: Colors.black),
          ],
        ),
      ),
    );
  }

  Widget taskWidget(double height, double width, String title) {
    return Container(
      // margin: EdgeInsets.symmetric(horizontal: width * 0.06, vertical: 10),
      padding: EdgeInsets.symmetric(vertical: height * 0.012),
      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
      width: width,
      decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [CommonWidgets().shadowBorder()],
          borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          SizedBox(height: height * 0.01),
          Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.03),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonWidgets().text(
                        text: "40%",
                        fontSize: 12,
                        fontweight: FontWeight.w700,
                        color: Colors.black),
                    Stack(
                      children: [
                        Container(
                          height: height * 0.008,
                          width: width * 0.7,
                          margin:
                              EdgeInsets.symmetric(horizontal: width * 0.02),
                          decoration: const BoxDecoration(
                              color: Color.fromRGBO(217, 217, 217, 1),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8))),
                        ),
                        Container(
                          height: height * 0.008,
                          width: (width * 0.72) * 0.40,
                          decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                  colors: [primaryLinear1, primaryLinear2]),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8))),
                        ),
                      ],
                    )
                  ],
                ),
                CommonWidgets().text(
                    text: title,
                    fontSize: 22,
                    fontweight: FontWeight.w600,
                    color: Colors.black),
                CommonWidgets().text(
                    text: "Task Title",
                    fontSize: 14,
                    fontweight: FontWeight.w500,
                    color: Colors.black),
                const Text(
                  "Describe here what is the current progress of the task max 2 liners",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: "urbanist",
                    fontWeight: FontWeight.w500,
                    color: Color.fromRGBO(140, 135, 135, 1),
                  ),
                ),
              ],
            ),
          ),
          Divider(),
          SizedBox(height: height * 0.006),
          Row(
            children: [
              Container(
                  height: height * 0.028,
                  width: width * 0.25,
                  margin: EdgeInsets.only(left: width * 0.03),
                  decoration: BoxDecoration(
                      color: mediumColor.withOpacity(0.24),
                      borderRadius: BorderRadius.circular(4)),
                  child: Center(
                    child: CommonWidgets().text(
                        text: "Medium Priority",
                        fontSize: 10,
                        fontweight: FontWeight.w600,
                        color: mediumColor),
                  )),
              SizedBox(width: width * 0.04),
              Row(
                children: [
                  Icon(Icons.calendar_month),
                  SizedBox(width: width * 0.02),
                  CommonWidgets().text(
                      text: "20-8-2024",
                      fontSize: 12,
                      fontweight: FontWeight.w600,
                      color: Colors.black),
                ],
              ),
              SizedBox(width: width * 0.06),
              Stack(
                children: [
                  Container(
                    height: height * 0.03,
                    width: height * 0.03,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: Colors.grey),
                  ),
                  Container(
                    height: height * 0.03,
                    width: height * 0.03,
                    margin: EdgeInsets.only(left: width * 0.025),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: Colors.yellow),
                  ),
                  Container(
                    height: height * 0.03,
                    width: height * 0.03,
                    margin: EdgeInsets.only(left: width * 0.05),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: Colors.red),
                  ),
                  Container(
                    height: height * 0.03,
                    width: height * 0.03,
                    margin: EdgeInsets.only(left: width * 0.075),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromRGBO(62, 61, 61, 1)),
                    child: Center(
                      child: CommonWidgets().text(
                          text: "+2",
                          fontSize: 12,
                          fontweight: FontWeight.w500,
                          color: Colors.white),
                    ),
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
