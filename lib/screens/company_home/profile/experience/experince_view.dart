import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/company_home/profile/experience/experince_viewModel.dart';
import 'package:hrflex/screens/company_home/profile/experience/experince_widget.dart';
import 'package:stacked/stacked.dart';

class ExperinceView extends StatelessWidget {
  const ExperinceView({super.key});

  @override
  Widget build(context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => ExperinceViewmodel(),
      builder: (context, viewModel, child) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              ExperinceWidget()
                  .experinceTitleWidget(height, width, "Experience"),
              Container(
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
                        "Contoure ",
                        "Part-time",
                        "Jan-2022",
                        "Dec-2023",
                        "2 years",
                        "Karchi, Sindh, Pakistan"),
                  ],
                ),
              ),
              ExperinceWidget()
                  .experinceTitleWidget(height, width, "Education"),
              Container(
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
            ],
          ),
        );
      },
    );
  }
}
