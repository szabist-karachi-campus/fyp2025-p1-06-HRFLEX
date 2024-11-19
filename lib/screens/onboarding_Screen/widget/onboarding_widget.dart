import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';

class OnboardingWidget {
  Widget page(
      double height,
      double width,
      BuildContext context,
      String buttonName,
      String title,
      String subTitle,
      String imagePath,
      VoidCallback fun) {
    return Column(
      children: [
        title != "Ready to Get Started?"
            ? SizedBox(height: height * 0.25)
            : SizedBox(
                height: height * 0.085,
              ),
        title == "Collaborate Smoothly"
            ? SizedBox(height: height * 0.01)
            : Container(),
        SvgPicture.asset(imagePath),
        // Title
        Container(
          padding: EdgeInsets.symmetric(horizontal: width * 0.01),
          child: Text(
            textAlign: TextAlign.center,
            title,
            style: TextStyle(
                color: Colors.black, fontSize: 30, fontWeight: FontWeight.w500),
          ),
        ),
        // subtitle
        Container(
          margin: EdgeInsets.symmetric(vertical: height * 0.015),
          padding: EdgeInsets.symmetric(horizontal: width * 0.06),
          child: Text(
            textAlign: TextAlign.center,
            subTitle,
            style: TextStyle(
                color: Colors.black.withOpacity(0.5),
                fontSize: 14,
                fontWeight: FontWeight.normal),
          ),
        ),
        //
        SizedBox(height: height * 0.01),
        // title == "Collaborate Smoothly"
        //     ? SizedBox(height: height * 0.03)
        //     : Container(),
        InkWell(
          onTap: fun,
          child: Container(
            height: height * 0.075,
            width: width * 0.92,
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(32)),
                color: primaryLinear2),
            child: Center(
                child: Text(
              buttonName,
              style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Urbanisyt",
                  fontSize: 16,
                  fontWeight: FontWeight.w500),
            )),
          ),
        ),
      ],
    );
  }
}
