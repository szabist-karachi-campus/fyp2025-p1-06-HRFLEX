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

  Widget dashBoardContiner(double height, double width, String title,
      String total, String svg, bool isStatsLoading,VoidCallback fun) {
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
      child: InkWell(
        onTap: fun,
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
              SizedBox(
                height: height * 0.06,
                child: Column(
                  children: [
                    isStatsLoading == true
                        ? Container(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.black,
                            ),
                          )
                        : CommonWidgets().text(
                            text: total,
                            fontSize: 30,
                            fontweight: FontWeight.w600,
                            color: Colors.black),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
