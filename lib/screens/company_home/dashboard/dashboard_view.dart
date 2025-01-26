import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/models/task.dart';
import 'package:hrflex/screens/company_home/dashboard/dashboard_viewModel.dart';
import 'package:hrflex/screens/company_home/dashboard/dashboard_widget.dart';
import 'package:stacked/stacked.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBatHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => DashboardViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: const Text(
              "Dashboard",
              style: TextStyle(
                  fontFamily: "urbanist",
                  color: primaryLinear2,
                  fontWeight: FontWeight.w700),
            ),
            actions: [
              DashboardWidget().appBarActionIcon(height, "notification"),
            ],
          ),
          drawer: Drawer(
            child: Column(
              children: [
                SizedBox(height: height * 0.7),
                InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('Logout Confirmation'),
                          content:
                              const Text('Are you sure you want to logout?'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text('Cancel'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                viewModel.logoutFun(context);
                              },
                              child: const Text('Logout'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Container(
                    height: 40,
                    width: 100,
                    decoration: const BoxDecoration(color: primaryLinear2),
                    child: const Center(
                      child: Text(
                        "Logout",
                        style: TextStyle(
                            fontFamily: "Urbanist",
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                )
              ],
            ),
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
                                DashboardWidget().dashBoardContiner(
                                    height,
                                    width,
                                    "Total Employee",
                                    "200",
                                    "total_employee"),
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
                            CommonWidgets().text(
                                text: "See All",
                                fontSize: 14,
                                fontweight: FontWeight.w600,
                                color: primaryLinear1),
                          ],
                        ),
                      ),

                      CarouselSlider.builder(
                          itemCount: tasks.length,
                          itemBuilder: (context, index, realIndex) {
                            return DashboardWidget().taskWidget(
                                height, width, tasks[index].projectName);
                          },
                          options: CarouselOptions(
                              viewportFraction: 1,
                              height: height * 0.26,
                              enableInfiniteScroll: false)),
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
