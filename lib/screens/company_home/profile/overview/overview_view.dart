import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/company_home/profile/overview/overview_viewModel.dart';
import 'package:hrflex/screens/company_home/profile/widget/widget.dart';
import 'package:stacked/stacked.dart';

class OverviewView extends StatelessWidget {
  const OverviewView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.nonReactive(
        viewModelBuilder: () => OverviewViewmodel(),
        builder: (context, viewModel, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                      boxShadow: [CommonWidgets().shadowBorder()],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8)),
                  margin: EdgeInsets.symmetric(
                      horizontal: width * 0.06, vertical: height * 0.02),
                  child: Column(
                    children: [
                      ProfileWidget().overViewtitle(
                          height, width, "Employee ID", "SY-12345"),
                      ProfileWidget()
                          .overViewtitle(height, width, "Phone", "03112203861"),
                      ProfileWidget().overViewtitle(
                          height, width, "Email", "m.shaheershah12@gmail.com"),
                      ProfileWidget().overViewtitle(
                          height, width, "Birthday", "8-july-2022"),
                      ProfileWidget()
                          .overViewtitle(height, width, "Gender", "MALE"),
                    ],
                  ),
                ),
                Container(
                  height: height * 0.11,
                  width: width,
                  padding: EdgeInsets.all(width * 0.03),
                  margin: EdgeInsets.symmetric(
                    horizontal: width * 0.06,
                  ),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                      boxShadow: [CommonWidgets().shadowBorder()]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonWidgets().text(
                          text: "Address",
                          fontSize: height * 0.018,
                          fontweight: FontWeight.w600,
                          color: Colors.black),
                      Text(
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        "99 3rd Ave, Block 5 Clifton, Karachi, Karachi City, Sindh 75600",
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontFamily: "urbanist",
                          fontSize: height * 0.016,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                  width: width,
                  margin: EdgeInsets.symmetric(
                      horizontal: width * 0.06, vertical: height * 0.02),
                  decoration: BoxDecoration(color: Colors.white),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonWidgets().text(
                          text: "Skills",
                          fontSize: height * 0.018,
                          fontweight: FontWeight.w600,
                          color: Colors.black),
                      Wrap(
                        children: [
                          ...List.generate(
                            viewModel.skills.length,
                            (index) {
                              return ProfileWidget().profileChip(
                                  height, width, viewModel.skills[index]);
                            },
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          );
        });
  }
}
