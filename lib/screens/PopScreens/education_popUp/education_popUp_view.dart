import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/PopScreens/education_popUp/education_popUp_viewModel.dart';
import 'package:hrflex/screens/edit_profile/edit_profile_widget.dart';
import 'package:stacked/stacked.dart';

class EducationPopupView extends StatelessWidget {
  const EducationPopupView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => EducationPopupViewmodel(),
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
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                    child: Form(
                      key: viewModel.formkey,
                      child: Column(
                        // Use Column here to let the content expand vertically
                        children: [
                          SizedBox(height: height * 0.02),
                          CommonWidgets().Input(
                              icon: "",
                              height: height,
                              width: width,
                              fun: viewModel.validateSchoolName,
                              controller: viewModel.schoolName,
                              hintText: "School i.e Cambridge University",
                              keyboardType: TextInputType.name,
                              verticalPadding: height * 0.02),
                          SizedBox(height: height * 0.02),
                          CommonWidgets().Input(
                              icon: "",
                              height: height,
                              width: width,
                              fun: viewModel.validateDegreeName,
                              controller: viewModel.degreeName,
                              hintText: "Degree i.e Bachelors",
                              keyboardType: TextInputType.name,
                              verticalPadding: height * 0.02),
                          SizedBox(height: height * 0.02),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Date starting date
                              EditProfileWidget().dateWidget(
                                context,
                                height * 0.9,
                                width * 0.9,
                                "Start Date",
                                viewModel.EduStartingDate,
                                () => viewModel.selectJobStartingDate(context),
                              ),
                              // Date ending date
                              EditProfileWidget().dateWidget(
                                context,
                                height * 0.9,
                                width * 0.9,
                                "End Date",
                                viewModel.EduEndDate,
                                () => viewModel.selectJobEndingDate(context),
                              ),
                            ],
                          ),
                          SizedBox(height: height * 0.02),
                          CommonWidgets().PrimaryButton(
                            height * 0.06,
                            width,
                            "Add Education",
                            primaryLinear2,
                            Colors.white,
                            () {
                              viewModel.addEducation(context);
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
          ),
        );
      },
    );
  }
}
