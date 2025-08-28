import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/education.dart';
import 'package:hrflex/models/work_experience.dart';
import 'package:hrflex/screens/Profiles/profile/experience/experince_widget.dart';
import 'package:hrflex/screens/edit_profile/edit_profile_viewModel.dart';
import 'package:hrflex/screens/edit_profile/edit_profile_widget.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class EditProfileView extends StatelessWidget {
  VoidCallback setState;
  double keyboardHeight;

  EditProfileView(this.setState, this.keyboardHeight);
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => EditProfileViewmodel(),
      builder: (context, viewModel, child) {
        return StatefulBuilder(
          builder: (context, setState) => Stack(
            children: [
              SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(bottom: keyboardHeight),
                  child: SizedBox(
                    width: width,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8.0, horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: const Icon(Icons.arrow_back_ios)),
                              Container(width: 2),
                              const Text(
                                "Edit Profile",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: primaryLinear2),
                              ),
                              InkWell(
                                onTap: () async {
                                  await viewModel.doneFun(context);
                                  this.setState();
                                },
                                child: Container(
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
                                ),
                              )
                            ],
                          ),
                        ),
                        Form(
                          key: viewModel.formKey,
                          child: Column(
                            children: [
                              // Profile image
                              Align(
                                alignment: Alignment.center,
                                child: SizedBox(
                                  width: height * 0.14,
                                  child: Stack(
                                    children: [
                                      Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Container(
                                            height: height * 0.14,
                                            decoration: BoxDecoration(
                                              color: Colors.grey,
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
                                          ),
                                          viewModel.imageLoading == true
                                              ? const Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                )
                                              : viewModel.image == null
                                                  ? Container(
                                                      height: height * 0.14,
                                                      width: height * 0.14,
                                                      // margin: EdgeInsets.all(10),
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: Colors
                                                            .grey.shade300,
                                                      ),
                                                      child: ClipOval(
                                                        child: GlobalizationProfile
                                                                    .Empprofile!
                                                                    .profile
                                                                    ?.profile_image! ==
                                                                ""
                                                            ? SvgPicture.asset(
                                                                "assets/svg/profileImg.svg")
                                                            : CachedNetworkImage(
                                                                imageUrl: GlobalizationProfile
                                                                        .Empprofile!
                                                                        .profile
                                                                        ?.profile_image ??
                                                                    "",
                                                                placeholder: (context,
                                                                        url) =>
                                                                    CircularProgressIndicator(),
                                                                fit:
                                                                    BoxFit.fill,
                                                              ),
                                                      ),
                                                    )
                                                  : Container(
                                                      height: height * 0.14,
                                                      width: height *
                                                          0.14, // Ensure the container is square
                                                      decoration: BoxDecoration(
                                                        color: Colors
                                                            .grey.shade300,
                                                        shape: BoxShape
                                                            .circle, // Makes the container circular
                                                      ),
                                                      clipBehavior: Clip
                                                          .antiAlias, // Clip the child widget to the container shape
                                                      child: viewModel.Imgurl !=
                                                              ""
                                                          ? Image.file(
                                                              viewModel.image!,
                                                              fit: BoxFit
                                                                  .cover, // Ensures the image covers the circular area
                                                            )
                                                          : Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle, // Makes the container circular
                                                              ),
                                                              clipBehavior: Clip
                                                                  .antiAlias,
                                                              child: Image.network(
                                                                  fit: BoxFit
                                                                      .cover,
                                                                  viewModel
                                                                      .Imgurl),
                                                            ),
                                                    ),
                                        ],
                                      ),
                                      Positioned(
                                        bottom: 1,
                                        right: 1,
                                        child: Container(
                                          height: height * 0.035,
                                          width: height * 0.035,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              shape: BoxShape.circle,
                                              boxShadow: [
                                                CommonWidgets().shadowBorder()
                                              ]),
                                          child: InkWell(
                                            onTap: () =>
                                                viewModel.pickImage(context),
                                            child: const Icon(
                                              Icons.camera_alt,
                                              color: primaryLinear1,
                                              size: 20,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: height * 0.02),

                              //Name edit
                              CommonWidgets().Input(
                                  icon: "",
                                  height: height,
                                  width: width,
                                  fun: viewModel.nameVerfication,
                                  controller: viewModel.nameController,
                                  hintText: "Name",
                                  keyboardType: TextInputType.name,
                                  verticalPadding: height * 0.02),
                              SizedBox(height: height * 0.02),

                              // Phone Number
                              CommonWidgets().Input(
                                  icon: "",
                                  height: height,
                                  width: width,
                                  fun: viewModel.validatePhoneNumber,
                                  controller: viewModel.phoneController,
                                  hintText: "Phone",
                                  keyboardType: TextInputType.phone,
                                  verticalPadding: height * 0.02),
                              SizedBox(height: height * 0.02),

                              CommonWidgets().Input(
                                  icon: "",
                                  height: height,
                                  width: width,
                                  fun: viewModel.validateEmail,
                                  controller: viewModel.emailAddress,
                                  hintText: "Email-address",
                                  keyboardType: TextInputType.name,
                                  verticalPadding: height * 0.02),
                              SizedBox(height: height * 0.02),

                              // birthday and gender
                              Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: width * 0.06),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Date
                                    EditProfileWidget().dateWidget(
                                      context,
                                      height,
                                      width,
                                      "Birthday",
                                      viewModel.birthday,
                                      () => viewModel
                                          .selectBirthDateDate(context),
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

                              //  address
                              CommonWidgets().Input(
                                  icon: "",
                                  height: height,
                                  width: width,
                                  fun: viewModel.validateAddress,
                                  controller: viewModel.addressController,
                                  hintText: "Address",
                                  keyboardType: TextInputType.streetAddress,
                                  verticalPadding: height * 0.02),
                              SizedBox(height: height * 0.02),

                              // skills
                              Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: width * 0.04),
                                child: Wrap(
                                  children: [
                                    ...List.generate(
                                      viewModel.skills.length,
                                      (index) {
                                        return EditProfileWidget()
                                            .editSkillChip(
                                                context,
                                                width,
                                                height,
                                                viewModel.skills[index],
                                                () => viewModel
                                                    .removeSkills(index),
                                                viewModel.skills);
                                      },
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(height: height * 0.02),

                              // Job Title
                              CommonWidgets().Input(
                                  icon: "",
                                  height: height,
                                  width: width,
                                  fun: viewModel.validateJobTitle,
                                  controller: viewModel.jobTitleController,
                                  hintText: "Job Title",
                                  keyboardType: TextInputType.name,
                                  verticalPadding: height * 0.02),
                              SizedBox(height: height * 0.02),

                              // Job description
                              CommonWidgets().Input(
                                  icon: "",
                                  height: height,
                                  width: width,
                                  fun: viewModel.validateJobDescription,
                                  controller:
                                      viewModel.jobDescriptionController,
                                  hintText: "Job Description",
                                  keyboardType: TextInputType.name,
                                  verticalPadding: height * 0.02),
                              SizedBox(height: height * 0.02),

                              // add experince
                              const Divider(),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: width * 0.06),
                                child: Column(
                                  children: [
                                    ...List.generate(
                                      viewModel.expreience.length,
                                      (index) {
                                        DateFormat displayFormat =
                                            DateFormat("MMM yyyy");
                                        log(viewModel
                                            .expreience[index].startingDate
                                            .toString());
                                        log(viewModel
                                            .expreience[index].endingDate
                                            .toString());
                                        return ExperinceWidget()
                                            .experinceWidget(
                                                height,
                                                width,
                                                viewModel
                                                    .expreience[index].title,
                                                viewModel
                                                    .expreience[index].company,
                                                viewModel
                                                    .expreience[index].jobType,
                                                displayFormat.format(viewModel
                                                    .expreience[index]
                                                    .startingDate),
                                                displayFormat.format(viewModel
                                                    .expreience[index]
                                                    .endingDate),
                                                viewModel.calculateDuration(
                                                  viewModel.expreience[index]
                                                      .startingDate
                                                      .toString(),
                                                  viewModel.expreience[index]
                                                      .endingDate
                                                      .toString(),
                                                ),
                                                viewModel.expreience[index]
                                                    .jobLocation);
                                      },
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(height: height * 0.02),
                              EditProfileWidget().addWidget(
                                height,
                                width,
                                "Experince",
                                () async {
                                  final experience = await Navigator.pushNamed(
                                      context, "/experince_popUp");
                                  viewModel.expreience
                                      .add(experience as WorkExperience);
                                  viewModel.notifyListeners();
                                },
                              ),

                              // ADD Education
                              SizedBox(height: height * 0.02),
                              const Divider(),
                              Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: width * 0.06),
                                child: Column(
                                  children: [
                                    ...List.generate(
                                      viewModel.education.length,
                                      (index) {
                                        DateFormat displayFormat =
                                            DateFormat("MMM yyyy");
                                        return ExperinceWidget()
                                            .experinceEduWidget(
                                                height,
                                                width,
                                                viewModel
                                                    .education[index].institute,
                                                viewModel.education[index]
                                                    .degreeName,
                                                displayFormat.format(
                                                    viewModel.education[index]
                                                        .startingDate),
                                                displayFormat.format(viewModel
                                                    .education[index]
                                                    .endingDate));
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: height * 0.02),
                              EditProfileWidget().addWidget(
                                height,
                                width,
                                "Education",
                                () async {
                                  final education = await Navigator.pushNamed(
                                      context, "/education_popUp");
                                  viewModel.notifyListeners();

                                  viewModel.education
                                      .add(education as Education);
                                },
                              ),
                              SizedBox(height: height * 0.02),
                              // const Divider(),
                              // SizedBox(height: height * 0.02),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              viewModel.isLoading == true
                  ? CommonWidgets().loadingAnimation(height, width)
                  : Container(),
            ],
          ),
        );
      },
    );
  }
}
