import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/PopScreens/education_popUp/education_popUp_viewModel.dart';
import 'package:hrflex/screens/edit_profile/edit_profile_widget.dart';
import 'package:stacked/stacked.dart';

class StatefulPopupView extends StatelessWidget {
  StatefulPopupView();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => StatefulPopupViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: width * 0.06),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(16)),
              height: height * 0.55,
              child: Column(
                children: [
                  // job title
                  SizedBox(height: height * 0.03),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                    child: CommonWidgets().Input(
                        icon: "",
                        height: height,
                        width: width,
                        fun: (p0) {},
                        controller: TextEditingController(),
                        hintText: "Job Title",
                        keyboardType: TextInputType.name,
                        verticalPadding: height * 0.02),
                  ),

                  // Company name
                  SizedBox(height: height * 0.02),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                    child: CommonWidgets().Input(
                        icon: "",
                        height: height,
                        width: width,
                        fun: (p0) {},
                        controller: TextEditingController(),
                        hintText: "Company Name",
                        keyboardType: TextInputType.name,
                        verticalPadding: height * 0.02),
                  ),

                  // employement Type
                  SizedBox(height: height * 0.02),
                  CommonWidgets().bottomSheetTextWidget(
                    context,
                    height,
                    width,
                    viewModel.jobType,
                    viewModel.selectedJobType,
                    (option) {
                      viewModel.selectedJobType = option;
                      Navigator.pop(context);
                      viewModel.notifyListeners();
                      log(option);
                      log(viewModel.selectedJobType.toString());
                    },
                  ),

                  SizedBox(height: height * 0.02),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Date starting date
                        EditProfileWidget().dateWidget(
                          context,
                          height * 0.9,
                          width * 0.9,
                          "Start Date",
                          viewModel.jobStartingDate,
                          () => viewModel.selectJobStartingDate(context),
                        ),
                        // Date ending date
                        EditProfileWidget().dateWidget(
                          context,
                          height * 0.9,
                          width * 0.9,
                          "End Date",
                          viewModel.jobEndDate,
                          () => viewModel.selectJobEndingDate(context),
                        ),
                      ],
                    ),
                  ),

                  // Location
                  SizedBox(height: height * 0.02),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                    child: CommonWidgets().Input(
                        icon: "",
                        height: height,
                        width: width,
                        fun: (p0) {},
                        controller: TextEditingController(),
                        hintText: "Location",
                        keyboardType: TextInputType.name,
                        verticalPadding: height * 0.02),
                  ),

                  SizedBox(height: height * 0.02),
                  Spacer(),
                  CommonWidgets().PrimaryButton(
                    height * 0.06,
                    width,
                    "Add Experince",
                    primaryLinear2,
                    Colors.white,
                    () {},
                  ),
                  SizedBox(height: height * 0.02),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
