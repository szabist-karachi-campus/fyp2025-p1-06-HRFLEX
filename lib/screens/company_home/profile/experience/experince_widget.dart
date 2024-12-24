import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrflex/common/common_widgets.dart';

class ExperinceWidget {
  Widget experinceWidget(
    double height,
    double width,
    String jobTitle,
    String company,
    String jobType,
    String startDate,
    String endDate,
    String totalDuration,
    String location,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.01),
        CommonWidgets().text(
          text: jobTitle,
          fontSize: height * 0.02,
          fontweight: FontWeight.w600,
          color: Colors.black,
        ),
        Container(
          padding: EdgeInsets.only(left: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.circle,
                    color: Colors.grey.shade300,
                    size: 12,
                  ),
                  Container(
                    padding: EdgeInsets.only(left: width * 0.05),
                    child: CommonWidgets().text(
                      text: company,
                      fontSize: height * 0.018,
                      fontweight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.only(left: width * 0.08),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonWidgets().text(
                      text: jobType,
                      fontSize: height * 0.016,
                      fontweight: FontWeight.w500,
                      color: Colors.black,
                    ),
                    CommonWidgets().text(
                      text: "$startDate to $endDate  - $totalDuration",
                      fontSize: height * 0.016,
                      fontweight: FontWeight.w500,
                      color: Colors.black,
                    ),
                    CommonWidgets().text(
                      text: location,
                      fontSize: height * 0.016,
                      fontweight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Divider(
        //   color: Colors.grey.shade300,
        // )
      ],
    );
  }

  Widget experinceTitleWidget(double height, double width, String title) {
    return Container(
      margin: EdgeInsets.only(
          left: width * 0.06, right: width * 0.06, bottom: height * 0.01),
      child: CommonWidgets().text(
        text: "$title:",
        fontSize: height * 0.024,
        fontweight: FontWeight.w600,
        color: Colors.black,
      ),
    );
  }

  Widget experinceEduWidget(double height, double width, String university,
      String degree, String startTime, String endTime) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.01),
        Text(
          university,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: height * 0.02,
            fontWeight: FontWeight.w600,
            fontFamily: "urbanist",
            color: Colors.black,
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonWidgets().text(
              text: degree,
              fontSize: height * 0.016,
              fontweight: FontWeight.w500,
              color: Colors.black,
            ),
            CommonWidgets().text(
              text: "$startTime - $endTime",
              fontSize: height * 0.016,
              fontweight: FontWeight.w500,
              color: Colors.black,
            ),
            Divider(
              color: Colors.grey.shade300,
            )
          ],
        ),
      ],
    );
  }
}
