import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/company_home/profile/experience/experince_view.dart';
import 'package:hrflex/screens/company_home/profile/overview/overview_view.dart';
import 'package:hrflex/screens/company_home/profile/profileTab/profileTab_view.dart';
import 'package:hrflex/screens/employee/profile/profile_viewModel.dart';
import 'package:hrflex/screens/edit_profile/edit_profile_view.dart';
import 'package:stacked/stacked.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBatHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ProfileViewmodel(),
      onViewModelReady: (viewModel) async => await viewModel.onready(),
      builder: (context, viewModel, child) {
        return viewModel.profileAll == null
            ? CommonWidgets().loadingAnimation(height, width)
            : Scaffold(
                backgroundColor: Colors.white,
                appBar: PreferredSize(
                    preferredSize: Size(width, appBatHeight),
                    child: CommonWidgets().appBarwithSuffix(
                      context,
                      "Profile",
                      IconButton(
                          onPressed: () {}, icon: const Icon(Icons.arrow_back)),
                      IconButton(
                          onPressed: () async {
                            showModalBottomSheet(
                              isScrollControlled: true,
                              context: context,
                              builder: (context) {
                                return Container(
                                  height: height - appBatHeight,
                                  width: width,
                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(24),
                                          topRight: Radius.circular(24))),
                                  child: EditProfileView(
                                    profile: viewModel.profileAll,
                                    onUpdate: () {
                                      viewModel.onready();
                                      viewModel.notifyListeners();
                                    },
                                  ),
                                );
                              },
                            );
                          },
                          icon: const Icon(
                            Icons.edit,
                            color: primaryLinear2,
                          )),
                    )),
                body: DefaultTabController(
                  length: 3,
                  child: Column(
                    children: [
                      SizedBox(
                        width: width,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              height: height * 0.15,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 6,
                                    color: Colors.grey.shade200,
                                    offset: const Offset(1, 1),
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child:
                                  viewModel.profileAll!.profile.profile_image ==
                                          ""
                                      ? SvgPicture.asset(
                                          "assets/svg/profileImg.svg",
                                        )
                                      : Container(
                                          height: height * 0.14,
                                          width: height *
                                              0.14, // Ensure the container is square
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade300,
                                            shape: BoxShape
                                                .circle, // Makes the container circular
                                          ),
                                          clipBehavior: Clip
                                              .antiAlias, // Clip the child widget to the container shape
                                          child: Image.network(viewModel
                                              .profileAll!
                                              .profile
                                              .profile_image!),

                                          // : Image.network(viewModel
                                          //     .profileAll!.profile.profile_image!),
                                        ),
                            ),
                            Padding(
                              padding:
                                  EdgeInsets.symmetric(vertical: height * 0.01),
                              child: CommonWidgets().text(
                                  text: viewModel.profileAll?.overview.name,
                                  fontSize: height * 0.025,
                                  fontweight: FontWeight.w600,
                                  color: Colors.black),
                            ),
                            const TabBar(
                              labelColor: primaryLinear2,
                              tabs: [
                                Tab(text: "Overview"),
                                Tab(text: "Profile"),
                                Tab(text: "Experience"),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Flexible(
                        child: TabBarView(
                          children: [
                            // overview tab
                            OverviewView(
                              profileAll: viewModel.profileAll!,
                            ),
                            ProfiletabView(
                              profileAll: viewModel.profileAll!,
                            ),
                            ExperinceView(
                              profileAll: viewModel.profileAll!,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
      },
    );
  }
}
