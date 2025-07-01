import 'dart:developer';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/task.dart';
import 'package:hrflex/screens/employee/dashboard_employee/dashboard_employee_viewModel.dart';
import 'package:hrflex/screens/employee/dashboard_employee/dashboard_employee_widget.dart';
import 'package:hrflex/services/local_notification_service.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:stacked/stacked.dart';

class DashboardEmployeeView extends StatelessWidget {
  DashboardEmployeeView({super.key});
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final notificationServicer = NotificationService();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => DashboardEmployeeViewmodel(context),
      onViewModelReady: (viewModel) => viewModel.onready(),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
              key: scaffoldKey,
              backgroundColor: Colors.white,
              appBar: PreferredSize(
                  preferredSize: Size(width, appBarHeight),
                  child: CommonWidgets().appBarProfile(
                      width,
                      height,
                      scaffoldKey,
                      "DashboardEmployeeView",
                      "",
                      notificationServicer)),
              drawer: CommonWidgets().drawerWidget(width, height, context),
              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: height * 0.015),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                      child: CommonWidgets().text(
                          text: viewModel.getGreetingMessage(),
                          fontSize: (height * width) * 0.000055,
                          fontweight: FontWeight.w600,
                          color: Colors.black),
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                      child: CommonWidgets().text(
                          text: GlobalizationProfile.Empprofile!.overview.name,
                          fontSize: (height * width) * 0.000058,
                          fontweight: FontWeight.w600,
                          color: Colors.black),
                    ),
                    SizedBox(height: height * 0.015),
                    Container(
                      height: height * 0.42,
                      width: width,
                      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.white,
                          boxShadow: [CommonWidgets().shadowBorder()]),
                      child: Column(
                        children: [
                          SizedBox(height: height * 0.01),
                          StreamBuilder<String>(
                            stream: viewModel.timeController.stream,
                            builder: (context, snapshot) {
                              if (snapshot.hasData) {
                                return CommonWidgets().text(
                                    text: snapshot.data,
                                    fontSize: 32,
                                    fontweight: FontWeight.w700,
                                    color: Colors.black);
                              }
                              return CircularProgressIndicator();
                            },
                          ),

                          // SizedBox(height: height * 0.01),
                          // CommonWidgets().text(
                          //     text: "08:00 AM",
                          //     fontSize: (height * width) * 0.000102,
                          //     fontweight: FontWeight.w700,
                          //     color: Colors.black),

                          CommonWidgets().text(
                              text: viewModel.getCurrentDate(),
                              fontSize: (height * width) * 0.000052,
                              fontweight: FontWeight.w500,
                              color: Colors.grey.shade400),
                          SizedBox(height: height * 0.01),

                          InkWell(
                            onTap: () async {
                              if (viewModel.isAttendaceOpen == true &&
                                  viewModel.isExpanded == false) {
                                Position latLng =
                                    await viewModel.getCurrentLocation();
                                viewModel.clickClockIn(
                                    GlobalizationEmployee.employee?.id ?? "",
                                    GlobalizationEmployee.employee!.company_id,
                                    GlobalizationEmployee
                                        .employee!.assignedLocationId,
                                    GlobalizationEmployee
                                        .employee!.assignedShiftId,
                                    latLng.latitude.toString(),
                                    latLng.longitude.toString(),

                                    // GlobalizationEmployee
                                    //     .employee!.coordinates.latitude
                                    //     .toString(),
                                    // GlobalizationEmployee
                                    //     .employee!.coordinates.longitude
                                    //     .toString(),
                                    DateTime.now().toIso8601String(),
                                    context);
                              }
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeInOut,
                              height: viewModel.isExpanded
                                  ? (height * width) * 0.0004
                                  : (height * width) *
                                      0.000455, // Adjust height
                              decoration: BoxDecoration(
                                gradient: viewModel.isExpanded
                                    ? const LinearGradient(colors: [
                                        Colors.transparent,
                                        Colors.transparent
                                      ])
                                    : const LinearGradient(
                                        colors: [
                                            primaryLinear1,
                                            primaryLinear2
                                          ],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter),
                                shape: BoxShape.circle,
                              ),
                              child: viewModel.isExpanded
                                  ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        AnimatedOpacity(
                                          duration:
                                              const Duration(milliseconds: 300),
                                          opacity:
                                              viewModel.isExpanded ? 1.0 : 0.0,
                                          child: Container(
                                            width: height * 0.14,
                                            height: height * 0.14,
                                            decoration: const BoxDecoration(
                                              gradient: LinearGradient(
                                                  colors: [
                                                    primaryLinear1,
                                                    primaryLinear2,
                                                  ],
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                InkWell(
                                                  onTap: () {
                                                    log("clock out");
                                                    viewModel
                                                        .clickClockOut(context);
                                                  },
                                                  child: SvgPicture.asset(
                                                    "assets/svg/clockOut.svg",
                                                    height: height * 0.05,
                                                  ),
                                                ),
                                                SizedBox(height: height * 0.01),
                                                CommonWidgets().text(
                                                    text: "Clock Out",
                                                    fontSize: 12,
                                                    fontweight: FontWeight.w600,
                                                    color: Colors.white)
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                            width: 10), // Space between circles
                                        AnimatedOpacity(
                                          duration:
                                              const Duration(milliseconds: 300),
                                          opacity:
                                              viewModel.isExpanded ? 1.0 : 0.0,
                                          child: InkWell(
                                            onTap: () {
                                              viewModel.onBreak == true
                                                  ? viewModel.break_out(context)
                                                  : viewModel.break_in(context);
                                            },
                                            child: Container(
                                              width:
                                                  height * 0.14, // Smaller size
                                              height: height * 0.14,
                                              decoration: const BoxDecoration(
                                                color: secondaryBtnColor,
                                                shape: BoxShape.circle,
                                              ),
                                              child: Center(
                                                child:
                                                    CommonWidgets().italicText(
                                                  text:
                                                      viewModel.onBreak == true
                                                          ? "Pause Break"
                                                          : "Start Break",
                                                  fontSize: 14,
                                                  fontweight: FontWeight.w600,
                                                  color: Colors.grey.shade700,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  : Container(
                                      height: height * 0.17,
                                      width: height * 0.17,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              SvgPicture.asset(
                                                  "assets/svg/tap.svg",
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
                                    ), // Empty when not expanded
                            ),
                          ),

                          SizedBox(height: height * 0.04),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              DashboardEmployeeWidget().statusWidget(height,
                                  viewModel.clockinTime!, "in", "Clock-In"),
                              DashboardEmployeeWidget().statusWidget(height,
                                  viewModel.clockoutTime!, "out", "Clock-Out"),
                              DashboardEmployeeWidget().statusWidget(
                                  height,
                                  viewModel.totalbreak ?? "--:--",
                                  "total",
                                  "Total break"),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: height * 0.02),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CommonWidgets().text(
                              text: "Tasks",
                              fontSize: 14,
                              fontweight: FontWeight.w600,
                              color: Colors.black),
                          InkWell(
                            onTap: () => Navigator.pushNamed(
                                context, "/all_task",
                                arguments: {"role": "emp"}),
                            child: CommonWidgets().text(
                                text: "See All",
                                fontSize: 14,
                                fontweight: FontWeight.w600,
                                color: primaryLinear2),
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    Stack(
                      children: [
                        viewModel.tasks.isEmpty
                            ? Container()
                            : CarouselSlider.builder(
                                itemCount: viewModel.tasks.length,
                                itemBuilder: (context, index, realIndex) {
                                  Task task = viewModel.tasks[index];
                                  List<String> profileImages =
                                      task.assignedProfiles.map((profile) {
                                    return profile.profile.profileImage == ""
                                        ? "null"
                                        : profile.profile.profileImage;
                                  }).toList();
                                  log(profileImages.toString());
                                  return CommonWidgets().taskWidget(
                                    context,
                                    height,
                                    width,
                                    task,
                                    profileImages,
                                    () async {
                                      await Navigator.pushNamed(
                                          context, "/create_task",
                                          arguments: {'task': task});

                                      viewModel.getEmpAllTask();
                                    },
                                    () {
                                      log("delete");
                                      viewModel.deleteTask(task.id);
                                    },
                                  );
                                },
                                options: CarouselOptions(
                                    viewportFraction: 1,
                                    height: height * 0.22,
                                    enableInfiniteScroll: true)),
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
                  ],
                ),
              ),
            ),
            viewModel.isloading == true
                ? CommonWidgets().loadingAnimation(height + appBarHeight, width)
                : Container(),
          ],
        );
      },
    );
  }
}
