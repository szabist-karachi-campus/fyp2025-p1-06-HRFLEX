import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/company_home/profile/widget/widget.dart';
import 'package:hrflex/screens/edit_profile/edit_profile_viewModel.dart';
import 'package:stacked/stacked.dart';

class EditProfileView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBatHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => EditProfileViewmodel(),
      builder: (context, viewModel, child) {
        return Container(
          width: width,
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(Icons.arrow_back_ios)),
                    Container(width: 2),
                    const Text(
                      "Edit Profile",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: primaryLinear2),
                    ),
                    Container(
                      height: 40,
                      width: 80,
                      decoration: BoxDecoration(
                          color: primaryLinear2,
                          borderRadius: BorderRadius.circular(24)),
                      child: Center(
                        child: CommonWidgets().text(
                            text: "Done",
                            fontSize: 14,
                            fontweight: FontWeight.w600,
                            color: Colors.white),
                      ),
                    )
                  ],
                ),
              ),
              Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        height: height * 0.14,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 6,
                              color: Colors.grey.shade200,
                              offset: const Offset(1, 1),
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: SvgPicture.asset(
                          "assets/svg/profileImg.svg",
                        ),
                      ),
                      Positioned(
                        bottom: 5,
                        right: 1,
                        child: Container(
                          height: height * 0.035,
                          width: height * 0.035,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [CommonWidgets().shadowBorder()]),
                          child: Center(
                            child: Icon(
                              Icons.edit,
                              color: primaryLinear1,
                              size: 20,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: height * 0.02),
                  CommonWidgets().Input(
                      icon: "",
                      height: height,
                      width: width,
                      fun: (p0) {},
                      controller: TextEditingController(),
                      hintText: "Name",
                      keyboardType: TextInputType.name,
                      verticalPadding: height * 0.02),
                  SizedBox(height: height * 0.02),
                  CommonWidgets().Input(
                      icon: "",
                      height: height,
                      width: width,
                      fun: (p0) {},
                      controller: TextEditingController(),
                      hintText: "Phone",
                      keyboardType: TextInputType.phone,
                      verticalPadding: height * 0.02),
                  SizedBox(height: height * 0.02),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Date
                        Container(
                          height: height * 0.07,
                          width: width * 0.4,
                          decoration: BoxDecoration(
                              color: searchBar,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.grey.shade200)),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () {
                              viewModel.selectDate(context);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 20),
                                  child: Text(
                                      viewModel.startingDate == null
                                          ? "Birthday"
                                          : viewModel.startingDate.toString(),
                                      style: const TextStyle(
                                          fontFamily: "Urbanist",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600)),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: width * 0.04),
                                  child: SvgPicture.asset(
                                      "assets/svg/calender.svg"),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Gender
                        CommonWidgets().genderSelectionWidget(
                          context,
                          height,
                          width,
                          viewModel.gender,
                          viewModel.gender == "male"
                              ? primaryLinear1
                              : Colors.grey,
                          viewModel.gender == "female"
                              ? Colors.pink
                              : Colors.grey,
                          () {
                            viewModel.gender = "male";
                            viewModel.notifyListeners();
                            Navigator.of(context).pop();
                          },
                          () {
                            viewModel.gender = "female";
                            viewModel.notifyListeners();
                            Navigator.of(context).pop();
                          },
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  CommonWidgets().Input(
                      icon: "",
                      height: height,
                      width: width,
                      fun: (p0) {},
                      controller: TextEditingController(),
                      hintText: "Address",
                      keyboardType: TextInputType.streetAddress,
                      verticalPadding: height * 0.02),
                  SizedBox(height: height * 0.02),
                  Wrap(
                    children: [
                      ...List.generate(
                        viewModel.skills.length,
                        (index) {
                          return Stack(
                            children: [
                              Container(
                                  margin:
                                      EdgeInsets.only(right: 10, bottom: 10),
                                  height: 35,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: Colors.grey.shade500),
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: width * 0.035,
                                        vertical: height * 0.007),
                                    child: viewModel.skills[index] == ""
                                        ? Container(
                                            width: 40,
                                            child: Center(
                                              child: Icon(Icons.add),
                                            ),
                                          )
                                        : CommonWidgets().text(
                                            text: viewModel.skills[index],
                                            fontSize: 14,
                                            fontweight: FontWeight.w600,
                                            color: Colors.grey.shade500),
                                  )),
                              Positioned(
                                right: 4,
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child: viewModel.skills[index] == ""
                                      ? Container()
                                      : Icon(Icons.cancel),
                                ),
                              )
                            ],
                          );
                        },
                      )
                    ],
                  )
                ],
              )
            ],
          ),
        );
      },
    );
  }
}
