import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/route/fade_transition.dart';
import 'package:hrflex/screens/PopScreens/experience_popUp/experience_popUp_view.dart';
import 'package:hrflex/screens/company_home/profile/experience/experince_widget.dart';
import 'package:hrflex/screens/edit_profile/edit_profile_viewModel.dart';
import 'package:hrflex/screens/edit_profile/edit_profile_widget.dart';
import 'package:stacked/stacked.dart';

class EditProfileView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => EditProfileViewmodel(),
      builder: (context, viewModel, child) {
        return SingleChildScrollView(
          child: SizedBox(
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
                    // Profile image
                    Align(
                      alignment: Alignment.center,
                      child: Container(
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
                                viewModel.image == null
                                    ? SvgPicture.asset(
                                        "assets/svg/profileImg.svg",
                                      )
                                    : Container(
                                        height: height * 0.14,
                                        width: height *
                                            0.14, // Ensure the container is square
                                        decoration: const BoxDecoration(
                                          color: Colors.grey,
                                          shape: BoxShape
                                              .circle, // Makes the container circular
                                        ),
                                        clipBehavior: Clip
                                            .antiAlias, // Clip the child widget to the container shape
                                        child: Image.file(
                                          viewModel.image!,
                                          fit: BoxFit
                                              .cover, // Ensures the image covers the circular area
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
                                  onTap: () => viewModel.pickImage(),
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
                        fun: (p0) {},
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
                        fun: (p0) {},
                        controller: viewModel.phoneController,
                        hintText: "Phone",
                        keyboardType: TextInputType.phone,
                        verticalPadding: height * 0.02),
                    SizedBox(height: height * 0.02),

                    // birthday and gender
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Date
                          EditProfileWidget().dateWidget(
                            context,
                            height,
                            width,
                            "Birthday",
                            viewModel.birthday,
                            () => viewModel.selectBirthDateDate(context),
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
                        fun: (p0) {},
                        controller: viewModel.addressController,
                        hintText: "Address",
                        keyboardType: TextInputType.streetAddress,
                        verticalPadding: height * 0.02),
                    SizedBox(height: height * 0.02),

                    // skills
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: width * 0.04),
                      child: Wrap(
                        children: [
                          ...List.generate(
                            viewModel.skills.length,
                            (index) {
                              return EditProfileWidget().editSkillChip(
                                  context,
                                  width,
                                  height,
                                  viewModel.skills[index],
                                  () => viewModel.removeSkills(index),
                                  EditProfileWidget().skillAdd(
                                    height,
                                    width,
                                    viewModel.skillController,
                                    () {
                                      if (viewModel.skillController.text ==
                                          "") {
                                        return;
                                      } else {
                                        viewModel.addskillFun(context);
                                      }
                                    },
                                  ));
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
                        fun: (p0) {},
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
                        fun: (p0) {},
                        controller: viewModel.jobDescriptionController,
                        hintText: "Job Description",
                        keyboardType: TextInputType.name,
                        verticalPadding: height * 0.02),
                    SizedBox(height: height * 0.02),

                    // add experince
                    const Divider(),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                      child: Column(
                        children: [
                          ExperinceWidget().experinceWidget(
                              height,
                              width,
                              "Flutter Developer",
                              "Systems Limited",
                              "Full-time",
                              "Jan-2024",
                              "Apr-2024",
                              "4 months",
                              "Karchi, Sindh, Pakistan"),
                          ExperinceWidget().experinceWidget(
                              height,
                              width,
                              "Flutter Developer",
                              "Systems Limited",
                              "Full-time",
                              "Jan-2024",
                              "Apr-2024",
                              "4 months",
                              "Karchi, Sindh, Pakistan"),
                        ],
                      ),
                    ),

                    SizedBox(height: height * 0.02),
                    EditProfileWidget().addWidget(
                      height,
                      width,
                      "Experince",
                      () {
                        Navigator.pushNamed(context, "/experince_popUp");
                      },
                    ),

                    SizedBox(height: height * 0.02),
                    const Divider(),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                      child: Column(
                        children: [
                          ExperinceWidget().experinceEduWidget(
                              height,
                              width,
                              "Shaheed Zulfiqar Ali Bhutto University of Technology",
                              "BSCS",
                              "Aug 2021",
                              "Aug 2025"),
                          ExperinceWidget().experinceEduWidget(
                              height,
                              width,
                              "Kohsar Degree College",
                              "Pre-Engineering",
                              "Aug 2018",
                              "Aug 2020"),
                        ],
                      ),
                    ),
                    SizedBox(height: height * 0.02),
                    EditProfileWidget().addWidget(
                      height,
                      width,
                      "Education",
                      () {
                        Navigator.pushNamed(context, "/education_popUp");
                      },
                    ),
                    SizedBox(height: height * 0.02),
                    // const Divider(),
                    // SizedBox(height: height * 0.02),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
