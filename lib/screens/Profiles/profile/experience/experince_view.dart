import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/screens/Profiles/profile/experience/experince_viewModel.dart';
import 'package:hrflex/screens/Profiles/profile/experience/experince_widget.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class ExperinceView extends StatelessWidget {
  ExperinceView({super.key});

  @override
  Widget build(context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ExperinceViewmodel(),
      onViewModelReady: (viewModel) {
        viewModel.onready();
        viewModel.notifyListeners();
      },
      builder: (context, viewModel, child) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              ExperinceWidget()
                  .experinceTitleWidget(height, width, "Experience"),
              viewModel.experiencelength == 0
                  ? Center(
                      child: CommonWidgets().italicText(
                          text: "No Expereience Added",
                          fontSize: 14,
                          fontweight: FontWeight.w500,
                          color: Colors.black),
                    )
                  : Container(
                      margin: EdgeInsets.only(
                          left: width * 0.06,
                          right: width * 0.06,
                          bottom: height * 0.01),
                      padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                      width: width,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [CommonWidgets().shadowBorder()],
                          borderRadius: BorderRadius.circular(8)),
                      child: Column(
                        children: [
                          ...List.generate(
                            GlobalizationProfile.Empprofile?.experience
                                    ?.workExperience.length ??
                                0,
                            (index) {
                              DateFormat format = DateFormat("MMM-yyyy");
                              return ExperinceWidget().experinceWidget(
                                height,
                                width,
                                GlobalizationProfile.Empprofile!.experience!
                                    .workExperience[index].title,
                                GlobalizationProfile.Empprofile!.experience!
                                    .workExperience[index].company,
                                GlobalizationProfile.Empprofile!.experience!
                                    .workExperience[index].jobType,
                                format
                                    .format(GlobalizationProfile
                                        .Empprofile!
                                        .experience!
                                        .workExperience[index]
                                        .startingDate)
                                    .toString(),
                                format
                                    .format(GlobalizationProfile
                                        .Empprofile!
                                        .experience!
                                        .workExperience[index]
                                        .endingDate)
                                    .toString(),
                                viewModel.calculateDuration(
                                    GlobalizationProfile.Empprofile!.experience!
                                        .workExperience[index].startingDate
                                        .toString(),
                                    GlobalizationProfile.Empprofile!.experience!
                                        .workExperience[index].endingDate
                                        .toString()),
                                GlobalizationProfile.Empprofile!.experience!
                                    .workExperience[index].jobLocation,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
              ExperinceWidget()
                  .experinceTitleWidget(height, width, "Education"),
              viewModel.educationlength == 0
                  ? Center(
                      child: CommonWidgets().italicText(
                          text: "No Education Added",
                          fontSize: 14,
                          fontweight: FontWeight.w500,
                          color: Colors.black),
                    )
                  : Container(
                      margin: EdgeInsets.only(
                          left: width * 0.06,
                          right: width * 0.06,
                          bottom: height * 0.01),
                      padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                      width: width,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [CommonWidgets().shadowBorder()],
                          borderRadius: BorderRadius.circular(8)),
                      child: Column(
                        children: [
                          ...List.generate(
                            GlobalizationProfile
                                    .Empprofile?.experience?.education.length ??
                                0,
                            (index) {
                              return ExperinceWidget().experinceEduWidget(
                                height,
                                width,
                                GlobalizationProfile.Empprofile!.experience!
                                    .education[index].institute,
                                GlobalizationProfile.Empprofile!.experience!
                                    .education[index].degreeName,
                                GlobalizationProfile.Empprofile!.experience!
                                    .education[index].startingDate
                                    .toString(),
                                GlobalizationProfile
                                    .Empprofile!.experience!.education[index]
                                    .toString(),
                              );
                            },
                          )
                          // ExperinceWidget().experinceEduWidget(
                          //     height,
                          //     width,
                          //     "Shaheed Zulfiqar Ali Bhutto University of Technology",
                          //     "BSCS",
                          //     "Aug 2021",
                          //     "Aug 2025"),
                          // ExperinceWidget().experinceEduWidget(
                          //     height,
                          //     width,
                          //     "Kohsar Degree College",
                          //     "Pre-Engineering",
                          //     "Aug 2018",
                          //     "Aug 2020"),
                        ],
                      ),
                    ),
            ],
          ),
        );
      },
    );
  }
}
