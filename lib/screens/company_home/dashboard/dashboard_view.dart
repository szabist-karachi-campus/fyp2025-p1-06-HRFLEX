import 'dart:developer';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/models/task.dart';
import 'package:hrflex/screens/company_home/dashboard/dashboard_viewModel.dart';
import 'package:hrflex/screens/company_home/dashboard/dashboard_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class DashboardView extends StatelessWidget {
  DashboardView({super.key});
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBatHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => DashboardViewmodel(context),
      builder: (context, viewModel, child) {
        log(GlobalizationCompany.company?.id ?? "");
        return Scaffold(
          key: scaffoldKey,
          backgroundColor: Colors.white,
          appBar: PreferredSize(
              preferredSize: Size(width, appBatHeight),
              child: CommonWidgets().appBarProfile(
                  width, height, scaffoldKey, "company", "Dashboard")),
          drawer: CommonWidgets().companyDrawerWidget(
            width,
            height,
            context,
            () {
              viewModel.logoutFun(context);
            },
          ),
          body: Stack(
            children: [
              Container(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // title
                      Container(
                        padding: EdgeInsets.symmetric(vertical: height * 0.02),
                        margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonWidgets().text(
                                text: viewModel.getGreetingMessage(),
                                fontSize: 14,
                                fontweight: FontWeight.w600,
                                color: Colors.black),
                            CommonWidgets().text(
                                text: GlobalizationCompanyprofile
                                        .companyProfile?.companyName ??
                                    "",
                                fontSize: 26,
                                fontweight: FontWeight.w700,
                                color: Colors.black),
                          ],
                        ),
                      ),

                      // dashboard container
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  onTap: () async {
                                    SharedPreferences _prefs =
                                        await SharedPreferences.getInstance();
                                    bool? init = _prefs.getBool("initalSetup");
                                    log(init.toString());
                                  },
                                  child: DashboardWidget().dashBoardContiner(
                                      height,
                                      width,
                                      "Total Employee",
                                      "200",
                                      "total_employee"),
                                ),
                                DashboardWidget().dashBoardContiner(height,
                                    width, "Total Leave", "10", "total_leave"),
                              ],
                            ),
                            SizedBox(height: height * 0.02),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                DashboardWidget().dashBoardContiner(height,
                                    width, "Total Break", "80", "total_break"),
                                DashboardWidget().dashBoardContiner(
                                    height,
                                    width,
                                    "Total Overtime",
                                    "27",
                                    "total_overtime"),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: height * 0.015),

                      Container(
                        margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CommonWidgets().text(
                                text: "Tasks",
                                fontSize: 18,
                                fontweight: FontWeight.w600,
                                color: Colors.black),
                            InkWell(
                              onTap: () => Navigator.pushNamed(
                                  context, "/all_task",
                                  arguments: {'role': 'comp'}),
                              child: CommonWidgets().text(
                                  text: "See All",
                                  fontSize: 14,
                                  fontweight: FontWeight.w600,
                                  color: primaryLinear1),
                            ),
                          ],
                        ),
                      ),

                      Stack(
                        children: [
                          CarouselSlider.builder(
                              itemCount: viewModel.tasks.length,
                              itemBuilder: (context, index, realIndex) {
                                Task task = viewModel.tasks[index];
                                List<String> profileImages =
                                    task.assignedProfiles.map((profile) {
                                  return profile.profile.profileImage == ""
                                      ? "null"
                                      : profile.profile.profileImage;
                                }).toList();
                                return CommonWidgets().taskWidget(
                                  context,
                                  height,
                                  width,
                                  task,
                                  profileImages,
                                  () async {
                                    final update = await Navigator.pushNamed(
                                        context, "/create_task",
                                        arguments: {'task': task});

                                    if (update == "update") {
                                      viewModel.getAllTasks();
                                    }
                                  },
                                  () {
                                    
                                  },
                                );
                              },
                              options: CarouselOptions(
                                  viewportFraction: 1,
                                  height: height * 0.22,
                                  enableInfiniteScroll: false)),
                          viewModel.isTaskLoading == true
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    backgroundColor: primaryLinear1,
                                    color: primaryLinear2,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Container(),
                        ],
                      ),
                    ]),
              ),
              viewModel.isLoading == true
                  ? CommonWidgets()
                      .loadingAnimation(height + appBatHeight, width)
                  : Container(),
            ],
          ),
        );
      },
    );
  }
}
