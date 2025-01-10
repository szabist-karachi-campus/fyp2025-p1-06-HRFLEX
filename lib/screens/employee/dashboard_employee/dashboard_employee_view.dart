import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/screens/company_home/dashboard/dashboard_widget.dart';
import 'package:hrflex/screens/employee/dashboard_employee/dashboard_employee_viewModel.dart';
import 'package:hrflex/screens/employee/dashboard_employee/dashboard_employee_widget.dart';
import 'package:stacked/stacked.dart';

class DashboardEmployeeView extends StatelessWidget {
  DashboardEmployeeView({super.key});
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => DashboardEmployeeViewmodel(),
      onViewModelReady: (viewModel) => viewModel.onready(),
      builder: (context, viewModel, child) {
        return Scaffold(
          key: scaffoldKey,
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: Size(width, appBarHeight),
            child: AppBar(
              backgroundColor: Colors.white,
              elevation: 15,
              shadowColor: Colors.grey.withOpacity(0.1),
              surfaceTintColor: Colors.white,
              leading: Row(
                children: [
                  SizedBox(
                    width: width * 0.03,
                  ),
                  Container(
                    height: height * 0.05,
                    width: height * 0.05,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(100),
                      onTap: () => scaffoldKey.currentState?.openDrawer(),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey.shade300,
                        ),
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: GlobalizationProfile
                                    .Empprofile!.profile.profile_image ??
                                "",
                            placeholder: (context, url) =>
                                const CircularProgressIndicator(),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                Container(
                  height: height * 0.045,
                  width: height * 0.045,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.black54,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: SvgPicture.asset("assets/svg/notification.svg"),
                  ),
                ),
                SizedBox(width: width * 0.04),
              ],
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonWidgets().text(
                      text: GlobalizationProfile.Empprofile!.overview.name,
                      fontSize: 18,
                      fontweight: FontWeight.w600,
                      color: Colors.black),
                  CommonWidgets().text(
                      text: GlobalizationProfile.Empprofile!.profile.jobTitle,
                      fontSize: 14,
                      fontweight: FontWeight.w400,
                      color: Colors.black)
                ],
              ),
            ),
          ),
          drawer: Drawer(
            backgroundColor: Colors.white,
            width: width * 0.7,
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.zero)),
          ),
          body: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: width * 0.06),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.015),
                  CommonWidgets().text(
                      text: viewModel.getGreetingMessage(),
                      fontSize: 14,
                      fontweight: FontWeight.w600,
                      color: Colors.black),
                  CommonWidgets().text(
                      text: GlobalizationProfile.Empprofile!.overview.name,
                      fontSize: 20,
                      fontweight: FontWeight.w600,
                      color: Colors.black),
                  SizedBox(height: height * 0.015),
                  Container(
                    height: height * 0.4,
                    width: width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white,
                        boxShadow: [CommonWidgets().shadowBorder()]),
                    child: Column(
                      children: [
                        // SizedBox(height: height * 0.01),
                        // StreamBuilder<String>(
                        //   stream: viewModel.timeController.stream,
                        //   builder: (context, snapshot) {
                        //     if (snapshot.hasData) {
                        //       return CommonWidgets().text(
                        //           text: snapshot.data,
                        //           fontSize: 32,
                        //           fontweight: FontWeight.w700,
                        //           color: Colors.black);
                        //     }
                        //     return CircularProgressIndicator();
                        //   },
                        // ),
                        SizedBox(height: height * 0.01),
                        CommonWidgets().text(
                            text: "08:00 AM",
                            fontSize: 28,
                            fontweight: FontWeight.w700,
                            color: Colors.black),

                        CommonWidgets().text(
                            text: viewModel.getCurrentDate(),
                            fontSize: 16,
                            fontweight: FontWeight.w500,
                            color: Colors.grey.shade400),
                        SizedBox(height: height * 0.01),
                        Container(
                          height: height * 0.17,
                          width: height * 0.17,
                          decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                  colors: [primaryLinear1, primaryLinear2],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter),
                              shape: BoxShape.circle),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  SizedBox(
                                    width: width * 0.095,
                                  ),
                                  SvgPicture.asset("assets/svg/tap.svg",
                                      height: height * 0.09),
                                ],
                              ),
                              CommonWidgets().text(
                                  text: "CLOCK-IN",
                                  fontSize: 14,
                                  fontweight: FontWeight.w600,
                                  color: Colors.white)
                            ],
                          ),
                        ),
                        SizedBox(height: height * 0.025),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            DashboardEmployeeWidget().statusWidget(
                                height, "08:00 AM", "in", "Clock-In"),
                            DashboardEmployeeWidget().statusWidget(
                                height, "-- / --", "out", "Clock-Out"),
                            DashboardEmployeeWidget().statusWidget(
                                height, "7 hours", "total", "Total Time"),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonWidgets().text(
                          text: "Tasks",
                          fontSize: 14,
                          fontweight: FontWeight.w600,
                          color: Colors.black),
                      CommonWidgets().text(
                          text: "See All",
                          fontSize: 14,
                          fontweight: FontWeight.w600,
                          color: primaryLinear2)
                    ],
                  ),
                  DashboardWidget().taskWidget(height, width, "aaa")
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
