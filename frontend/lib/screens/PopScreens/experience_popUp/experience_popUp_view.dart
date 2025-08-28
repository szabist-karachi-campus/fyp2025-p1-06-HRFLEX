import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/PopScreens/experience_popUp/experience_popUp_viewModel.dart';
import 'package:hrflex/screens/edit_profile/edit_profile_widget.dart';
import 'package:stacked/stacked.dart';

class ExperiencePopupView extends StatelessWidget {
  ExperiencePopupView();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ExperiencePopupViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: SingleChildScrollView(
              // Wrap the entire body in SingleChildScrollView
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: width),
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16)),
                  child: Form(
                    key: viewModel.formKey,
                    child: Column(
                      // Use Column here to let the content expand vertically
                      children: [
                        // Job title input field
                        SizedBox(height: height * 0.03),
                        Container(
                          margin:
                              EdgeInsets.symmetric(horizontal: width * 0.06),
                          child: CommonWidgets().Input(
                              icon: "",
                              height: height,
                              width: width,
                              fun: viewModel.validateJobTitle,
                              controller: viewModel.jobTitle,
                              hintText: "Job Title",
                              keyboardType: TextInputType.name,
                              verticalPadding: height * 0.02),
                        ),

                        // Company name input field
                        SizedBox(height: height * 0.02),
                        Container(
                          margin:
                              EdgeInsets.symmetric(horizontal: width * 0.06),
                          child: CommonWidgets().Input(
                              icon: "",
                              height: height,
                              width: width,
                              fun: viewModel.validateCompanyName,
                              controller: viewModel.companyName,
                              hintText: "Company Name",
                              keyboardType: TextInputType.name,
                              verticalPadding: height * 0.02),
                        ),

                        // Employment Type
                        SizedBox(height: height * 0.02),
                        CommonWidgets().bottomSheetTextWidget(
                          context,
                          height,
                          width,
                          "Select",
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

                        // Date starting and ending
                        SizedBox(height: height * 0.02),
                        Container(
                          margin:
                              EdgeInsets.symmetric(horizontal: width * 0.06),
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

                        // Location input field
                        SizedBox(height: height * 0.02),
                        Container(
                          margin:
                              EdgeInsets.symmetric(horizontal: width * 0.06),
                          child: CommonWidgets().Input(
                              icon: "",
                              height: height,
                              width: width,
                              fun: viewModel.validateLocation,
                              controller: viewModel.location,
                              hintText: "Location",
                              keyboardType: TextInputType.name,
                              verticalPadding: height * 0.02),
                        ),

                        // Submit Button
                        SizedBox(height: height * 0.02),
                        CommonWidgets().PrimaryButton(
                          height * 0.06,
                          width,
                          "Add Experience",
                          primaryLinear2,
                          Colors.white,
                          () {
                            // Navigator.pop(context);
                            viewModel.AddExperience(context);
                          },
                        ),
                        SizedBox(height: height * 0.02),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
