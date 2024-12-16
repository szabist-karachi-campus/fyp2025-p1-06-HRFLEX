import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/company_home/profile/profile_viewModel.dart';
import 'package:stacked/stacked.dart';

class ProfiletabView extends StatelessWidget {
  const ProfiletabView({super.key});

  @override
  Widget build(context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => ProfileViewmodel(),
      builder: (context, viewModel, child) {
        return SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.only(
                left: width * 0.06, right: width * 0.06, top: height * 0.02),
            child: Column(
              children: [
                Container(
                  width: width,
                  height: height * 0.12,
                  padding: EdgeInsets.symmetric(
                      horizontal: width * 0.03, vertical: height * 0.015),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [CommonWidgets().shadowBorder()]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonWidgets().text(
                          text: "Job Title:",
                          fontSize: height * 0.02,
                          fontweight: FontWeight.w500,
                          color: Colors.black),
                      Spacer(),
                      CommonWidgets().text(
                          text: "Junior Flutter Developer",
                          fontSize: height * 0.022,
                          fontweight: FontWeight.w600,
                          color: Colors.black),
                      CommonWidgets().text(
                          text: "Joined 20 - Jan - 2022",
                          fontSize: height * 0.013,
                          fontweight: FontWeight.w500,
                          color: Colors.grey),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.015),
                Container(
                  width: width,
                  padding: EdgeInsets.symmetric(
                      horizontal: width * 0.03, vertical: height * 0.015),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [CommonWidgets().shadowBorder()]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonWidgets().text(
                          text: "Job Description:",
                          fontSize: height * 0.02,
                          fontweight: FontWeight.w500,
                          color: Colors.black),
                      Text(
                        "Will work on different project as a Frontend developer ",
                        style: TextStyle(
                            fontSize: height * 0.02,
                            fontFamily: "urbanist",
                            fontWeight: FontWeight.w600,
                            color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
