import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/common_widgets.dart';

class MessageWidgets {
  Widget messageWidget(double width, double height) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
      padding: EdgeInsets.only(bottom: height * 0.04),
      child: Row(
        children: [
          // Image
          Container(
            height: height * 0.065,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.shade300,
            ),
            child: ClipOval(
                child: SvgPicture.asset(
              "assets/svg/profileImg.svg",
              height: height * 0.065,
            )),
          ),
          SizedBox(width: width * 0.025),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // name and date
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonWidgets().text(
                        text: "Hassan Ali",
                        fontSize: 16,
                        fontweight: FontWeight.w600,
                        color: Colors.black),
                    // I want to spave here but main axis alignmet not working
                    CommonWidgets().text(
                        text: "01/09/2024",
                        fontSize: 12,
                        fontweight: FontWeight.w400,
                        color: Colors.black),
                  ],
                ),

                //  chat
                CommonWidgets().text(
                    text: "I completed the task you told me to do.",
                    fontSize: 14,
                    fontweight: FontWeight.w400,
                    color: Colors.grey.shade600),
              ],
            ),
          )
        ],
      ),
    );
  }
}
