import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';

import '../../../../common/common_widgets.dart';

class ViewAttendanceRecordWidgets {
  Widget Record(
      double height,
      double width,
      String name,
      String designation,
      String profileImage,
      String arriveAt,
      String departureAt,
      String totalBreaks,
      String status) {
    return Column(
      children: [
        SizedBox(height: height * 0.01),
        Container(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.02, vertical: height * 0.01),
          margin: EdgeInsets.symmetric(horizontal: width * 0.06),
          width: width,
          height: height * 0.10,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6), topRight: Radius.circular(6)),
            color: Colors.white,
            boxShadow: [CommonWidgets().shadowBorder()],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: height * 0.06,
                width: height * 0.06,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade300,
                  ),
                  child: ClipOval(
                    child: profileImage == "" || profileImage == null
                        ? SvgPicture.asset("assets/svg/profileImg.svg")
                        : CachedNetworkImage(imageUrl: profileImage),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonWidgets().text(
                      text: name,
                      fontSize: 16,
                      fontweight: FontWeight.w600,
                      color: primaryLinear1),
                  CommonWidgets().text(
                      text: designation,
                      fontSize: 14,
                      fontweight: FontWeight.w500,
                      color: Colors.grey.shade700),
                ],
              )
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: width * 0.06),
          height: height * 0.08,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(6),
                bottomRight: Radius.circular(6)),
            color: Colors.grey.shade300,
          ),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.02),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CommonWidgets().text(
                        text: "Arrival",
                        fontSize: 10,
                        fontweight: FontWeight.w600,
                        color: Colors.grey.shade500),
                    CommonWidgets().text(
                        text: arriveAt,
                        fontSize: 10,
                        fontweight: FontWeight.w700,
                        color: primaryLinear1),
                  ],
                ),
                Container(
                  height: height * 0.06,
                  width: width * 0.005,
                  decoration: BoxDecoration(color: Colors.grey.shade200),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CommonWidgets().text(
                        text: "Departure",
                        fontSize: 10,
                        fontweight: FontWeight.w600,
                        color: Colors.grey.shade500),
                    CommonWidgets().text(
                        text: departureAt,
                        fontSize: 10,
                        fontweight: FontWeight.w700,
                        color: primaryLinear1),
                  ],
                ),
                Container(
                  height: height * 0.06,
                  width: width * 0.005,
                  decoration: BoxDecoration(color: Colors.grey.shade200),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CommonWidgets().text(
                        text: "Total Breaks",
                        fontSize: 10,
                        fontweight: FontWeight.w600,
                        color: Colors.grey.shade500),
                    CommonWidgets().text(
                        text: totalBreaks,
                        fontSize: 10,
                        fontweight: FontWeight.w700,
                        color: primaryLinear1),
                  ],
                ),
                Container(
                  height: height * 0.06,
                  width: width * 0.005,
                  decoration: BoxDecoration(color: Colors.grey.shade200),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CommonWidgets().text(
                        text: "Attendance",
                        fontSize: 10,
                        fontweight: FontWeight.w600,
                        color: Colors.grey.shade500),
                    CommonWidgets().text(
                        text: status,
                        fontSize: 10,
                        fontweight: FontWeight.w700,
                        color: primaryLinear1),
                  ],
                ),
              ],
            ),
          ),
        )
      ],
    );
  }



  TextStyle textStyle(Color color, double size) {
    return TextStyle(
      color: color,
      fontFamily: "Urbanist",
      fontSize: size,
      fontWeight: FontWeight.w500,
    );
  }

}
