import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/models/Company.dart';
import 'package:hrflex/screens/inital_setup/inital_setup_screen/company_inital_setup_viewModel.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:stacked/stacked.dart';

class CompanyInitalSetupView extends StatelessWidget {
  const CompanyInitalSetupView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBatHeight = AppBar().preferredSize.height;
    double statusBarHeight = MediaQuery.of(context).padding.top;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => CompanyInitalSetupViewmodel(),
      onViewModelReady: (viewModel) => viewModel.onReady(context),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.white,
              appBar: PreferredSize(
                  preferredSize: Size(width, appBatHeight),
                  child: CommonWidgets().titleAppBar(context, "Create HR")),
              body: Form(
                key: viewModel.formKey,
                child: SingleChildScrollView(
                  child: Container(
                    height: (height - appBatHeight - statusBarHeight),
                    child: Column(
                      children: [
                        // HR name textfield.
                        CommonWidgets().Input(
                            icon: 'Profile.svg',
                            height: height,
                            width: width,
                            fun: viewModel.nameValidator,
                            controller: viewModel.hrName,
                            hintText: "HR Name",
                            keyboardType: TextInputType.name,
                            verticalPadding: 18),
                        SizedBox(height: height * 0.03),

                        // HR email textfield
                        CommonWidgets().Input(
                            icon: "Message.svg",
                            height: height,
                            width: width,
                            fun: viewModel.emailValidator,
                            controller: viewModel.hrEmail,
                            hintText: "HR Email",
                            keyboardType: TextInputType.emailAddress,
                            verticalPadding: 18),
                        SizedBox(height: height * 0.03),

                        // Designation bottom sheet field
                        CommonWidgets().bottomSheetTextWidget(
                          context,
                          height,
                          width,
                          "Select Designation",
                          viewModel.hrdesignation,
                          viewModel.designation,
                          (option) {
                            viewModel.designation = option;
                            Navigator.pop(context);
                            viewModel.notifyListeners();
                            log(option);
                          },
                        ),
                        SizedBox(height: height * 0.04),

                        //  gender and joining date.
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // Gender Selection
                            Container(
                              height: height * 0.065,
                              width: width * 0.4,
                              decoration: BoxDecoration(
                                  color: searchBar,
                                  borderRadius: BorderRadius.circular(16),
                                  border:
                                      Border.all(color: Colors.grey.shade200)),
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
                                                    BorderRadius.circular(32)),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Container(
                                                  height: 160,
                                                  width: 130,
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              16),
                                                      border: Border.all(
                                                        color:
                                                            viewModel.gender ==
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
                                                        color:
                                                            viewModel.gender ==
                                                                    "male"
                                                                ? primaryLinear1
                                                                : Colors.grey,
                                                      ),
                                                      CommonWidgets().text(
                                                        text: "Male",
                                                        fontSize: 16,
                                                        fontweight:
                                                            FontWeight.w700,
                                                        color:
                                                            viewModel.gender ==
                                                                    "male"
                                                                ? primaryLinear1
                                                                : Colors.grey,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    viewModel.gender = "female";
                                                    viewModel.notifyListeners();
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Container(
                                                    height: 160,
                                                    width: 130,
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(16),
                                                        border: Border.all(
                                                          color: viewModel
                                                                      .gender ==
                                                                  "female"
                                                              ? Colors.pink
                                                              : Colors.grey,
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
                                                        CommonWidgets().text(
                                                          text: "Female",
                                                          fontSize: 16,
                                                          fontweight:
                                                              FontWeight.w700,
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
                                      padding: const EdgeInsets.only(left: 20),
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
                                  border:
                                      Border.all(color: Colors.grey.shade200)),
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
                                            : viewModel.joiningDate.toString(),
                                        style: const TextStyle(
                                            fontFamily: "Urbanist",
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600)),
                                    SvgPicture.asset("assets/svg/calender.svg"),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.04),

                        // select in which branch this employee will work.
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
                        SizedBox(height: height * 0.04),

                        // select in which shift on which employee will work.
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
                        SizedBox(height: height * 0.04),

                        Spacer(),
                        CommonWidgets().PrimaryButton(
                          height * 0.065,
                          width,
                          "Create HR",
                          primaryBtnColor,
                          Colors.white,
                          () {
                            final isValidated =
                                viewModel.formKey.currentState!.validate();
                            if (isValidated) {
                              if (viewModel.joiningDate == "" ||
                                  viewModel.joiningDate == null) {
                                CommonWidgets()
                                    .snackBar("Add Joining Date", context);
                              } else {
                                viewModel.validateAndSubmit(context);
                              }
                            }
                          },
                        ),
                        SizedBox(height: height * 0.03),
                      ],
                    ),
                  ),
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
