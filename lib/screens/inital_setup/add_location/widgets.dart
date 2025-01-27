import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';

class AddLocationWidgets {
  Widget locationWidget(
    BuildContext context,
    double height,
    double width,
    String title,
    String address,
    bool isDefault,
  ) {
    return Container(
      height: height * 0.09,
      width: width,
      margin: EdgeInsets.only(
          left: width * 0.06, right: width * 0.06, top: width * 0.04),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [CommonWidgets().shadowBorder()],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            margin: EdgeInsets.only(left: 4),
            height: height * 0.07,
            width: height * 0.07,
            decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromRGBO(27, 172, 75, 0.1)),
            child: Container(
              margin: EdgeInsets.all(9),
              decoration:
                  BoxDecoration(shape: BoxShape.circle, color: primaryLinear1),
              child: Container(
                padding: EdgeInsets.all(8),
                child: SvgPicture.asset(
                  "assets/svg/Location.svg",
                ),
              ),
            ),
          ),
          Container(
            width: width * 0.65,
            padding: EdgeInsets.only(left: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    CommonWidgets().text(
                        text: title,
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: Colors.black),
                    isDefault == true
                        ? Container(
                            height: height * 0.035,
                            width: width * 0.16,
                            margin: EdgeInsets.only(left: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Color.fromRGBO(27, 172, 75, 0.1),
                            ),
                            child: Center(
                              child: CommonWidgets().text(
                                  text: "Default",
                                  fontSize: 10,
                                  fontweight: FontWeight.w600,
                                  color: primaryLinear1),
                            ),
                          )
                        : Container(),
                  ],
                ),
                CommonWidgets().text(
                    text: address,
                    fontSize: 14,
                    fontweight: FontWeight.w400,
                    color: Color.fromRGBO(97, 97, 97, 1)),
              ],
            ),
          ),
          // const Padding(
          //   padding: const EdgeInsets.all(12.0),
          //   child: Icon(
          //     Icons.edit,
          //     color: primaryLinear1,
          //     size: 25,
          //   ),
          // )
        ],
      ),
    );
  }
}
