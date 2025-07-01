import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/repositories/profile_repository.dart';
import 'package:hrflex/screens/all_employee/all_employee_viewModel.dart';
import 'package:hrflex/screens/all_employee/all_employee_wiget.dart';
import 'package:hrflex/screens/employee/profile/profile_view.dart';
import 'package:hrflex/services/local_notification_service.dart';
import 'package:stacked/stacked.dart';

// ignore: must_be_immutable
class AllEmployeeView extends StatelessWidget {
  String role;
  AllEmployeeView(this.role);
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final notificationServicer = NotificationService();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;

    return ViewModelBuilder.reactive(
      viewModelBuilder: () => AllEmployeeViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.grey.shade50,
          key: scaffoldKey,
          appBar: PreferredSize(
              preferredSize: Size(width, appBarHeight),
              child: CommonWidgets().appBarProfile(width, height, scaffoldKey,
                  role == "emp" ? "emp" : "company", "Employee Directory",notificationServicer)),
          drawer: role == "company"
              ? CommonWidgets().companyDrawerWidget(
                  width,
                  height,
                  context,
                  () {
                    viewModel.CompanylogoutFun(context);
                  },
                )
              : CommonWidgets().drawerWidget(width, height, context),
          body: Column(
            children: [
              Expanded(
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
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error_outline,
                                size: 64, color: Colors.grey.shade400),
                            const SizedBox(height: 16),
                            Text('Error: ${snapshot.error}',
                                style: TextStyle(color: Colors.grey.shade600)),
                          ],
                        ),
                      );
                    }
                    if (snapshot.hasData &&
                        snapshot.data != null &&
                        snapshot.data!.isNotEmpty) {
                      // Filter out current user and sort alphabetically
                      List<ProfileAll> filteredProfiles = snapshot.data!
                          .where((profile) =>
                              profile.overview.employee_id !=
                              GlobalizationProfile
                                  .Empprofile?.overview.employee_id)
                          .toList();

                      filteredProfiles.sort((a, b) => a.overview.name!
                          .toLowerCase()
                          .compareTo(b.overview.name!.toLowerCase()));

                      // Group by first letter
                      Map<String, List<ProfileAll>> groupedProfiles = {};
                      for (var profile in filteredProfiles) {
                        String firstLetter = profile.overview.name!.isNotEmpty
                            ? profile.overview.name![0].toUpperCase()
                            : '#';
                        if (!groupedProfiles.containsKey(firstLetter)) {
                          groupedProfiles[firstLetter] = [];
                        }
                        groupedProfiles[firstLetter]!.add(profile);
                      }

                      // Sort the keys alphabetically
                      List<String> sortedKeys = groupedProfiles.keys.toList()
                        ..sort();

                      return ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: sortedKeys.length,
                        itemBuilder: (context, index) {
                          String letter = sortedKeys[index];
                          List<ProfileAll> profiles = groupedProfiles[letter]!;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Alphabet Header
                              Container(
                                margin:
                                    const EdgeInsets.only(top: 16, bottom: 8),
                                child: Row(
                                  children: [
                                    Text(
                                      letter,
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey.shade700,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Container(
                                        height: 0.5,
                                        color: Colors.grey.shade300,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Employee Cards for this letter
                              ...profiles
                                  .map((profile) => GestureDetector(
                                        onTap: () {
                                          GlobalizationProfile.viewProfile =
                                              profile;
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      ProfileView('view')));
                                        },
                                        child: Container(
                                          margin:
                                              const EdgeInsets.only(bottom: 8),
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                                color: Colors.grey.shade200),
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                height: 40,
                                                width: 40,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.grey.shade100,
                                                ),
                                                child: ClipOval(
                                                  child: profile.profile
                                                              .profile_image ==
                                                          ""
                                                      ? SvgPicture.asset(
                                                          "assets/svg/profileImg.svg",
                                                          fit: BoxFit.cover,
                                                        )
                                                      : Image.network(
                                                          profile.profile
                                                              .profile_image!,
                                                          fit: BoxFit.cover,
                                                          errorBuilder:
                                                              (context, error,
                                                                  stackTrace) {
                                                            return SvgPicture
                                                                .asset(
                                                              "assets/svg/profileImg.svg",
                                                              fit: BoxFit.cover,
                                                            );
                                                          },
                                                        ),
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      profile.overview.name!,
                                                      style: const TextStyle(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: Colors.black87,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 2),
                                                    Text(
                                                      profile.profile.jobTitle!,
                                                      style: TextStyle(
                                                        fontSize: 13,
                                                        color: Colors
                                                            .grey.shade600,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ))
                                  .toList(),
                            ],
                          );
                        },
                      );
                    } else {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.people_outline,
                              size: 64,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No employees found',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'There are no employees to display at the moment.',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      );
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
