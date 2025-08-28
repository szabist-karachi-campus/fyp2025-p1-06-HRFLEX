import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/screens/Profiles/profile/overview/overview_viewModel.dart';
import 'package:hrflex/screens/Profiles/profile/widget/widget.dart';
import 'package:stacked/stacked.dart';

class OverviewView extends StatelessWidget {
  String callingPage;
  OverviewView(this.callingPage, {super.key});

  @override
  Widget build(BuildContext context) {
    log("overview ${callingPage}");
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
        viewModelBuilder: () => OverviewViewmodel(callingPage),
        builder: (context, viewModel, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                      boxShadow: [CommonWidgets().shadowBorder()],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8)),
                  margin: EdgeInsets.symmetric(
                      horizontal: width * 0.06, vertical: height * 0.02),
                  child: Column(
                    children: [
                      ProfileWidget().overViewtitle(
                          height, width, "Employee ID", "SY-12345"),
                      ProfileWidget().overViewtitle(height, width, "Phone",
                          viewModel.profile!.overview.phoneNo ?? ""),
                      ProfileWidget().overViewtitle(height, width, "Email",
                          viewModel.profile!.overview.email ?? ""),
                      ProfileWidget().overViewtitle(
                          height,
                          width,
                          "Birthday",
                          viewModel.profile!.overview.birthday == ""
                              ? ""
                              : viewModel.format.format(DateTime.parse(
                                  viewModel.profile!.overview.birthday!))),
                      ProfileWidget().overViewtitle(
                          height,
                          width,
                          "Gender",
                          viewModel.profile!.overview.gender!.toUpperCase() ??
                              ""),
                    ],
                  ),
                ),
                Container(
                  height: height * 0.11,
                  width: width,
                  padding: EdgeInsets.all(width * 0.03),
                  margin: EdgeInsets.symmetric(
                    horizontal: width * 0.06,
                  ),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                      boxShadow: [CommonWidgets().shadowBorder()]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonWidgets().text(
                          text: "Address",
                          fontSize: height * 0.018,
                          fontweight: FontWeight.w600,
                          color: Colors.black),
                      Text(
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        viewModel.profile!.overview.address ?? "",
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontFamily: "urbanist",
                          fontSize: height * 0.016,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                  width: width,
                  margin: EdgeInsets.symmetric(
                      horizontal: width * 0.06, vertical: height * 0.02),
                  decoration: BoxDecoration(color: Colors.white),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonWidgets().text(
                          text: "Skills",
                          fontSize: height * 0.018,
                          fontweight: FontWeight.w600,
                          color: Colors.black),
                      viewModel.skillsLength == 0
                          ? Center(
                              child: CommonWidgets().italicText(
                                  text: "No Skills",
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                  color: Colors.black),
                            )
                          : Wrap(
                              children: [
                                ...List.generate(
                                  viewModel.skillsLength,
                                  (index) {
                                    return viewModel.profile!.overview
                                                .skills?[index].length ==
                                            0
                                        ? Container()
                                        : ProfileWidget().profileChip(
                                            height,
                                            width,
                                            viewModel.profile!.overview
                                                    .skills?[index] ??
                                                "");
                                  },
                                )
                              ],
                            )
                    ],
                  ),
                ),
              ],
            ),
          );
        });
  }
}
