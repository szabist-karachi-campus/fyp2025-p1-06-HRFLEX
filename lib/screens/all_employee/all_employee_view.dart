import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/repositories/profile_repository.dart';
import 'package:hrflex/screens/Leave_Request/all_leave_request/all_leave_request_widget.dart';
import 'package:hrflex/screens/all_employee/all_employee_viewModel.dart';
import 'package:hrflex/screens/all_employee/all_employee_wiget.dart';
import 'package:hrflex/screens/employee/profile/profile_view.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:stacked/stacked.dart';

class AllEmployeeView extends StatelessWidget {
  String role;
  AllEmployeeView(this.role);
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => AllEmployeeViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          key: scaffoldKey,
          appBar: role == "emp"
              ? PreferredSize(
                  preferredSize: Size(width, appBarHeight),
                  child: CommonWidgets().appBarProfile(width, height,
                      scaffoldKey, "AllEmployee", "All Employee"))
              : AppBar(),
          drawer: Drawer(),
          body: Column(
            children: [
              SizedBox(height: height * 0.02),
              // ListTile(
              //   leading: Container(
              //     height: height * 0.06,
              //     width: height * 0.06,
              //     decoration: BoxDecoration(
              //       color: Colors.grey.shade300,
              //       shape: BoxShape.circle,
              //     ),
              //   ),
              //   title: Align(
              //     alignment: Alignment
              //         .centerLeft, // Ensures the width constraint applies
              //     child: Container(
              //       width: width * 0.6, // Now it will respect this width
              //       height: height * 0.015,
              //       decoration: BoxDecoration(
              //         color: Colors.grey.shade300,
              //         borderRadius: BorderRadius.circular(12),
              //       ),
              //     ),
              //   ),
              //   subtitle: Align(
              //     alignment: Alignment.centerLeft,
              //     child: Container(
              //       width: width * 0.5,
              //       height: height * 0.015,
              //       decoration: BoxDecoration(
              //         color: Colors.grey.shade300,
              //         borderRadius: BorderRadius.circular(12),
              //       ),
              //     ),
              //   ),
              // ),
              // Align(
              //   alignment: Alignment.topRight,
              //   child: Container(
              //     width: width * 0.79,
              //     height: 4,
              //     decoration: BoxDecoration(
              //         color: Colors.grey.shade300,
              //         borderRadius: BorderRadius.circular(6)),
              //   ),
              // ),

              Flexible(
                child: FutureBuilder<List<ProfileAll>>(
                  future: role == "emp"
                      ? ProfileRepository().getEmployeeProfiles(
                          GlobalizationEmployee.employee?.company_id ?? '')
                      : ProfileRepository().getEmployeeProfiles(
                          GlobalizationCompanyprofile
                                  .companyProfile?.companyId ??
                              ""),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return AllEmployeeWiget().loadingWidget(height, width);
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    }
                    if (snapshot.hasData &&
                        snapshot.data != null &&
                        snapshot.data!.isNotEmpty) {
                      return ListView.builder(
                        itemCount: snapshot.data!.length,
                        itemBuilder: (context, index) {
                          final profile = snapshot.data![index];
                          log(GlobalizationEmployee.employee!.company_id
                              .toString());

                          return profile.overview.employee_id !=
                                  GlobalizationProfile
                                      .Empprofile!.overview.employee_id
                              ? Container(
                                  padding: EdgeInsets.symmetric(vertical: 10),
                                  child: ListTile(
                                    onTap: () {
                                      GlobalizationProfile.viewProfile =
                                          profile;
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  ProfileView('view')));
                                    },
                                    leading: Container(
                                      height: height * 0.06,
                                      width: height * 0.06,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.grey.shade300,
                                      ),
                                      child: ClipOval(
                                        child: profile.profile.profile_image ==
                                                ""
                                            ? SvgPicture.asset(
                                                "assets/svg/profileImg.svg")
                                            : Image.network(
                                                profile.profile.profile_image!),
                                      ),
                                    ),
                                    title: CommonWidgets().text(
                                        text: profile.overview.name,
                                        fontSize: 16,
                                        fontweight: FontWeight.w600,
                                        color: Colors.black),
                                    subtitle: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CommonWidgets().text(
                                            text: profile.profile.jobTitle,
                                            fontSize: 14,
                                            fontweight: FontWeight.w500,
                                            color: Colors.grey.shade600),
                                        SizedBox(height: 10),
                                        Container(
                                          width: width,
                                          height: 3,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(2),
                                              color: Colors.grey.shade500),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : Container();
                        },
                      );
                    } else {
                      return Center(child: Text('No profiles found.'));
                    }
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
