import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/screens/one_to_one_message/one_to_one_message_view.dart';

class MessageWidgets {
  // widget for message screen that have all the people you can message
  Widget messageWidget(double width, double height,BuildContext context, Empoloyee employee) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
      padding: EdgeInsets.only(bottom: height * 0.04),
      child: InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => OneToOneMessageView(employee),
              ));
        },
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

            // Name, last message and time
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // name and date
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonWidgets().text(
                          text: employee.employeeName,
                          fontSize: 16,
                          fontweight: FontWeight.w600,
                          color: Colors.black),
                      // I want to spave here but main axis alignmet not working
                      CommonWidgets().text(
                          text: employee.joinedAt,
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
      ),
    );
  }
}
