import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/route/fade_transition.dart';
import 'package:hrflex/screens/PopScreens/education_popUp/education_popUp_view.dart';

class EditProfileWidget {
  Widget editSkillChip(BuildContext context, double width, double height,
      String skill, VoidCallback deleteChipFun, Widget skillAddWidget) {
    return Container(
      child: Stack(
        children: [
          Container(
              margin: const EdgeInsets.only(right: 10, bottom: 10),
              height: 35,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade500),
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.035, vertical: height * 0.007),
                child: skill == ""
                    ? Container(
                        width: 55,
                        child: InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return skillAddWidget;
                              },
                            );
                            //   Navigator.of(context).push(
                            //       createRouteFadeBackground(StatefulPopupView(
                            //     height: height * 0.25,
                            //     width: width,
                            //     body: skillAddWidget,
                            //   )));
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CommonWidgets().italicText(
                                  text: "Skill",
                                  fontSize: height * 0.016,
                                  fontweight: FontWeight.w500,
                                  color: Colors.black),
                              Icon(
                                Icons.add,
                                size: height * 0.02,
                              ),
                            ],
                          ),
                        ),
                      )
                    : CommonWidgets().text(
                        text: skill,
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: Colors.grey.shade500),
              )),
          Positioned(
            right: 2,
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: skill == ""
                  ? const SizedBox()
                  : InkWell(
                      onTap: deleteChipFun, child: const Icon(Icons.cancel)),
            ),
          )
        ],
      ),
    );
  }

  Widget dateWidget(BuildContext context, double height, double width,
      String title, String? startingdate, VoidCallback selectDateFun) {
    return Container(
      height: height * 0.07,
      width: width * 0.4,
      decoration: BoxDecoration(
          color: searchBar,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: selectDateFun,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(startingdate == null ? title : startingdate,
                  style: const TextStyle(
                      fontFamily: "Urbanist",
                      fontSize: 14,
                      fontWeight: FontWeight.w600)),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              child: SvgPicture.asset("assets/svg/calender.svg"),
            ),
          ],
        ),
      ),
    );
  }

  Widget addWidget(
      double height, double width, String name, VoidCallback addFun) {
    return InkWell(
      onTap: addFun,
      child: Container(
        height: height * 0.05,
        width: width,
        margin: EdgeInsets.symmetric(horizontal: width * 0.06),
        decoration: BoxDecoration(
            border: Border.all(color: primaryLinear1),
            borderRadius: BorderRadius.all(Radius.circular(12))),
        child: Center(
          child: CommonWidgets().italicText(
              text: "Add $name",
              fontSize: 16,
              fontweight: FontWeight.w500,
              color: primaryLinear2),
        ),
      ),
    );
  }

  Widget skillAdd(double height, double width,
      TextEditingController skillController, VoidCallback skillAddFun) {
    return Column(
      children: [
        SizedBox(height: height * 0.02),
        Container(
          margin: EdgeInsets.symmetric(horizontal: width * 0.06),
          child: CommonWidgets().Input(
              icon: "",
              height: height,
              width: width,
              fun: (p0) {},
              controller: skillController,
              hintText: "Skills i.e Devops Engineer",
              keyboardType: TextInputType.name,
              verticalPadding: height * 0.02),
        ),
        Spacer(),
        CommonWidgets().PrimaryButton(
          height * 0.05,
          width,
          "Add Skill",
          primaryLinear2,
          Colors.white,
          skillAddFun,
        ),
        SizedBox(height: height * 0.02),
      ],
    );
  }
}
