import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';

class ProfileWidget {
  Widget overViewtitle(
      double height, double width, String title, String subtitle) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
            right: height * 0.015,
            left: height * 0.015,
            top: height * 0.01,
            bottom: height * 0.004,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonWidgets().text(
                  text: title,
                  fontSize: height * 0.018,
                  fontweight: FontWeight.w600,
                  color: Colors.black),
              CommonWidgets().text(
                  text: subtitle,
                  fontSize: height * 0.016,
                  fontweight: FontWeight.w600,
                  color: Colors.grey.shade400),
            ],
          ),
        ),
        Divider(
          endIndent: width * 0.03,
          indent: width * 0.03,
          color: Colors.grey.shade200,
        ),
      ],
    );
  }

  Widget profileChip(double height, double width, String title) {
    return Container(
        margin: EdgeInsets.only(right: 10, bottom: 10),
        height: 35,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade500),
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.035, vertical: height * 0.007),
          child: CommonWidgets().text(
              text: title,
              fontSize: 14,
              fontweight: FontWeight.w600,
              color: Colors.grey.shade500),
        ));
  }
}
