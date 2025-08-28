import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/message/new_recruitment/new_recruitment_viewModel.dart';
import 'package:stacked/stacked.dart';

class NewRecruitmentView extends StatelessWidget {
  String role;
  NewRecruitmentView(this.role, {super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => NewRecruitmentViewmodel(role),
      onViewModelReady: (viewModel) => viewModel.onReady(context),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.white,
              appBar: PreferredSize(
                  preferredSize: Size(width, appBarHeight),
                  child:
                      CommonWidgets().appBar(context, "New Recruitment", true)),
              body: Stack(
                children: [
                  SingleChildScrollView(
                    child: Form(
                      key: viewModel.formKey,
                      child: Column(
                        children: [
                          // Employee Name
                          SizedBox(height: height * 0.01),
                          CommonWidgets().Input(
                            icon: "",
                            height: height,
                            width: width,
                            fun: viewModel.validateName,
                            controller: viewModel.employeeName,
                            hintText: "Employee Name",
                            keyboardType: TextInputType.name,
                            verticalPadding: 18,
                          ),

                          // employee email
                          SizedBox(height: height * 0.02),
                          CommonWidgets().Input(
                            icon: "",
                            height: height,
                            width: width,
                            fun: viewModel.validateEmail,
                            controller: viewModel.employeeEmail,
                            hintText: "Employee E-Mail",
                            keyboardType: TextInputType.emailAddress,
                            verticalPadding: 18,
                          ),

                          // gender selection, joining date
                          SizedBox(height: height * 0.02),
                          Container(
                            margin:
                                EdgeInsets.symmetric(horizontal: width * 0.06),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Gender Selection
                                Container(
                                  height: height * 0.065,
                                  width: width * 0.4,
                                  decoration: BoxDecoration(
                                      color: searchBar,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                          color: Colors.grey.shade200)),
                                  child: InkWell(
                                    onTap: () {
                                      showModalBottomSheet(
                                        context: context,
                                        builder: (context) {
                                          return InkWell(
                                            onTap: () {
                                              viewModel.gender = "male";
                                              viewModel.notifyListeners();
                                              Navigator.of(context).pop();
                                            },
                                            child: Container(
                                                width: double.infinity,
                                                height: height * 0.25,
                                                decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            32)),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  children: [
                                                    Container(
                                                      height: 160,
                                                      width: 130,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(16),
                                                          border: Border.all(
                                                            color: viewModel
                                                                        .gender ==
                                                                    "male"
                                                                ? primaryLinear1
                                                                : Colors.grey,
                                                          )),
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceEvenly,
                                                        children: [
                                                          SvgPicture.asset(
                                                            "assets/svg/male.svg",
                                                            height: 120,
                                                            color: viewModel
                                                                        .gender ==
                                                                    "male"
                                                                ? primaryLinear1
                                                                : Colors.grey,
                                                          ),
                                                          CommonWidgets().text(
                                                            text: "Male",
                                                            fontSize: 16,
                                                            fontweight:
                                                                FontWeight.w700,
                                                            color: viewModel
                                                                        .gender ==
                                                                    "male"
                                                                ? primaryLinear1
                                                                : Colors.grey,
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        viewModel.gender =
                                                            "female";
                                                        viewModel
                                                            .notifyListeners();
                                                        Navigator.of(context)
                                                            .pop();
                                                      },
                                                      child: Container(
                                                        height: 160,
                                                        width: 130,
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            16),
                                                                border:
                                                                    Border.all(
                                                                  color: viewModel
                                                                              .gender ==
                                                                          "female"
                                                                      ? Colors
                                                                          .pink
                                                                      : Colors
                                                                          .grey,
                                                                )),
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceEvenly,
                                                          children: [
                                                            SvgPicture.asset(
                                                              "assets/svg/female.svg",
                                                              height: 110,
                                                              color: viewModel
                                                                          .gender ==
                                                                      "female"
                                                                  ? Colors.pink
                                                                  : Colors.grey,
                                                            ),
                                                            CommonWidgets()
                                                                .text(
                                                              text: "Female",
                                                              fontSize: 16,
                                                              fontweight:
                                                                  FontWeight
                                                                      .w700,
                                                              color: viewModel
                                                                          .gender ==
                                                                      "female"
                                                                  ? Colors.pink
                                                                  : Colors.grey,
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                )),
                                          );
                                        },
                                      );
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 20),
                                          child: Text(viewModel.gender,
                                              style: const TextStyle(
                                                  fontFamily: "Urbanist",
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600)),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: width * 0.04),
                                          child: SvgPicture.asset(
                                              "assets/svg/arrow_down.svg"),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                // Date Selection
                                Container(
                                  height: height * 0.065,
                                  width: width * 0.4,
                                  decoration: BoxDecoration(
                                      color: searchBar,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                          color: Colors.grey.shade200)),
                                  child: InkWell(
                                    onTap: () {
                                      viewModel.selectDate(context);
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Text(
                                            viewModel.joiningDate == null
                                                ? "Joining Date"
                                                : viewModel.joiningDate
                                                    .toString(),
                                            style: const TextStyle(
                                                fontFamily: "Urbanist",
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600)),
                                        SvgPicture.asset(
                                            "assets/svg/calender.svg"),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // designation
                          SizedBox(height: height * 0.02),
                          CommonWidgets().Input(
                              icon: "",
                              height: height,
                              width: width,
                              fun: viewModel.validateDesignation,
                              controller: viewModel.employeeDesignation,
                              hintText: "Designation",
                              keyboardType: TextInputType.name,
                              verticalPadding: 18),

                          // departments
                          SizedBox(height: height * 0.02),
                          CommonWidgets().bottomSheetTextWidget(
                            context,
                            height,
                            width,
                            "Select Department",
                            viewModel.departments,
                            viewModel.selectedDepartment,
                            (option) {
                              viewModel.selectedDepartment = option;
                              Navigator.pop(context);
                              viewModel.notifyListeners();
                              log(option);
                            },
                          ),

                          // select in which branch this employee will work.
                          SizedBox(height: height * 0.02),
                          CommonWidgets().bottomSheetTextWidget(
                            context,
                            height,
                            width,
                            "Select Location",
                            viewModel.allLocations
                                .map((e) => e.addressTitle)
                                .toList(),
                            viewModel.selectedLocation ?? "Choose a location",
                            (value) {
                              viewModel.selectedLocation = value;
                              viewModel.selectedShift =
                                  null; // Reset shift when location changes
                              Navigator.pop(context);
                              viewModel.notifyListeners();
                            },
                          ),

                          // select in which shift on which employee will work.
                          SizedBox(height: height * 0.02),
                          if (viewModel.selectedLocation != null)
                            CommonWidgets().bottomSheetTextWidget(
                              context,
                              height,
                              width,
                              "Select Shift",
                              viewModel.allLocations
                                  .firstWhere((loc) =>
                                      loc.addressTitle ==
                                      viewModel.selectedLocation)
                                  .shifts
                                  .map((shift) => shift.shiftTitle)
                                  .toList(),
                              viewModel.selectedShift ?? "Choose a Shift",
                              (value) {
                                viewModel.selectedShift = value;
                                Navigator.pop(context);
                                viewModel.notifyListeners();
                              },
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              bottomNavigationBar: // primary button
                  Container(
                margin: EdgeInsets.only(bottom: height * 0.02),
                child: CommonWidgets().PrimaryButton(
                  height * 0.065,
                  width,
                  "Create Employee",
                  primaryBtnColor,
                  Colors.white,
                  () {
                    viewModel.completeEmployeeAdd(
                        context,
                        viewModel.employeeName.text,
                        viewModel.employeeEmail.text,
                        viewModel.gender,
                        viewModel.joiningDate!,
                        viewModel.employeeDesignation.text,
                        viewModel.selectedDepartment);
                  },
                ),
              ),
            ),
            viewModel.isLoading == true
                ? CommonWidgets().loadingAnimation(height, width)
                : Container(),
          ],
        );
      },
    );
  }
}
