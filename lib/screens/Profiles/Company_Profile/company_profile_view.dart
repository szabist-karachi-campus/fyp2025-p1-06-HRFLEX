import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/screens/Profiles/Company_Profile/company_profile_viewModel.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/screens/Profiles/Company_Profile/company_profile_widgets.dart';
import 'package:hrflex/screens/Profiles/profile/widget/widget.dart';
import 'package:stacked/stacked.dart';

class CompanyProfileView extends StatelessWidget {
  const CompanyProfileView({super.key});

  @override
  Widget build(context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => CompanyProfileViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
              preferredSize: Size(width, appBarHeight),
              child: CommonWidgets().appBarwithSuffix(
                context,
                "Profile",
                const Icon(Icons.arrow_back),
                InkWell(
                  onTap: () {
                    showModalBottomSheet(
                      isScrollControlled: true,
                      context: context,
                      builder: (context) {
                        return Container(
                          height: height - appBarHeight,
                          width: width,
                          decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(24),
                                  topRight: Radius.circular(24))),
                          child: CompanyProfileWidgets().editWidget(
                            context,
                            height,
                            width,
                            viewModel.formKey,
                            () => viewModel.pickImage(context),
                            viewModel,
                          ),
                        );
                      },
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.only(right: 15.0),
                    child: Icon(
                      Icons.edit,
                      color: primaryLinear2,
                    ),
                  ),
                ),
              )),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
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
                              // GlobalizationProfile
                              //             .Empprofile!.profile.profile_image ==
                              //         ""
                              //     ?
                              SvgPicture.asset(
                            "assets/svg/profileImg.svg",
                          )
                          // : Container(
                          //     height: height * 0.14,
                          //     width: height *
                          //         0.14, // Ensure the container is square
                          //     decoration: BoxDecoration(
                          //       color: Colors.grey.shade300,
                          //       shape: BoxShape
                          //           .circle, // Makes the container circular
                          //     ),
                          //     clipBehavior: Clip
                          //         .antiAlias, // Clip the child widget to the container shape
                          //     child: Image.network(GlobalizationProfile
                          //         .Empprofile!.profile.profile_image!),

                          //     // : Image.network(viewModel
                          //     //     .profileAll!.profile.profile_image!),
                          //   ),
                          ),
                      Padding(
                        padding: EdgeInsets.only(top: height * 0.01),
                        child: CommonWidgets().text(
                            text: GlobalizationCompanyprofile
                                .companyProfile?.companyName,
                            fontSize: height * 0.025,
                            fontweight: FontWeight.w600,
                            color: Colors.black),
                      ),
                      Text(
                        textAlign: TextAlign.center,
                        GlobalizationCompanyprofile
                                .companyProfile?.companySlogan ??
                            "Add Tag-line",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: height * 0.018,
                          fontFamily: "urbanist",
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: CommonWidgets().text(
                            text: "Overview",
                            fontSize: height * 0.026,
                            fontweight: FontWeight.w600,
                            color: Colors.black),
                      ),
                      Container(
                        padding: const EdgeInsets.all(10),
                        width: width,
                        decoration: BoxDecoration(
                            boxShadow: [CommonWidgets().shadowBorder()],
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12)),
                        child: Text(
                          textAlign: TextAlign.justify,
                          GlobalizationCompanyprofile
                                      .companyProfile?.companyOverview ==
                                  ""
                              ? "Add Description"
                              : GlobalizationCompanyprofile
                                  .companyProfile!.companyOverview,
                          style: const TextStyle(
                              fontFamily: "Urbanist",
                              fontWeight: FontWeight.w500,
                              fontSize: 14),
                        ),
                      ),
                      SizedBox(height: height * 0.01),
                      Align(
                        alignment: Alignment.topLeft,
                        child: CommonWidgets().text(
                            text: "Details",
                            fontSize: height * 0.026,
                            fontweight: FontWeight.w600,
                            color: Colors.black),
                      ),
                      Container(
                        decoration: BoxDecoration(
                            boxShadow: [CommonWidgets().shadowBorder()],
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12)),
                        child: Column(
                          children: [
                            ProfileWidget().overViewtitle(
                                height, width, "Website", "link"),
                            ProfileWidget().overViewtitle(
                                height,
                                width,
                                "Phone",
                                GlobalizationCompanyprofile
                                        .companyProfile?.companyPhone ??
                                    "---"),
                            ProfileWidget().overViewtitle(height, width,
                                "Email", "m.shahherrshsh@gmail.com"),
                            ProfileWidget().overViewtitle(
                                height,
                                width,
                                "Company Size",
                                "${GlobalizationCompanyprofile.companyProfile?.companySizeMin} - ${GlobalizationCompanyprofile.companyProfile?.companySizeMax} Employees"),
                            ProfileWidget().overViewtitle(
                                height,
                                width,
                                "Company Type",
                                GlobalizationCompanyprofile
                                        .companyProfile?.company_industry ??
                                    "---"),
                            ProfileWidget().overViewtitle(height, width,
                                "Head Quarters", "Karachi, Sindh"),
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.01),
                      Align(
                        alignment: Alignment.topLeft,
                        child: CommonWidgets().text(
                            text: "Social Media",
                            fontSize: height * 0.026,
                            fontweight: FontWeight.w600,
                            color: Colors.black),
                      ),
                      Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                              boxShadow: [CommonWidgets().shadowBorder()],
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            children: [
                              CompanyProfileWidgets().socialmediaTab(
                                "linkedin",
                                "LinkedIn",
                                'link',
                                () {
                                  viewModel.openURL(
                                      GlobalizationCompanyprofile.companyProfile
                                              ?.companyLinkedinLink ??
                                          "",
                                      context);
                                },
                              ),
                              CompanyProfileWidgets().socialmediaTab(
                                "github",
                                "GitHub",
                                'link',
                                () {
                                  viewModel.openURL(
                                      GlobalizationCompanyprofile.companyProfile
                                              ?.companyGithubLink ??
                                          "",
                                      context);
                                },
                              ),
                              CompanyProfileWidgets().socialmediaTab(
                                "facebook",
                                "Facebook",
                                'link',
                                () {
                                  viewModel.openURL(
                                      GlobalizationCompanyprofile.companyProfile
                                              ?.companyFacebookLink ??
                                          "",
                                      context);
                                },
                              ),
                              CompanyProfileWidgets().socialmediaTab(
                                "twitter",
                                "Twitter",
                                'link',
                                () {
                                  viewModel.openURL(
                                      GlobalizationCompanyprofile.companyProfile
                                              ?.companyTwitterLink ??
                                          "",
                                      context);
                                },
                              ),
                              CompanyProfileWidgets().socialmediaTab(
                                "instagram",
                                "Instagram",
                                'link',
                                () {
                                  viewModel.openURL(
                                      GlobalizationCompanyprofile.companyProfile
                                              ?.companyInstagramLink ??
                                          "",
                                      context);
                                },
                              ),
                            ],
                          )),
                      SizedBox(height: height * 0.01),
                      Align(
                        alignment: Alignment.topLeft,
                        child: CommonWidgets().text(
                            text: "Location",
                            fontSize: height * 0.026,
                            fontweight: FontWeight.w600,
                            color: Colors.black),
                      ),
                      SizedBox(height: height * 0.01),
                      Container(
                        width: width,
                        padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white,
                            boxShadow: [CommonWidgets().shadowBorder()]),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ...List.generate(
                              GlobalizationCompanyprofile
                                      .companyProfile?.companyLocation.length ??
                                  0,
                              (index) {
                                return CompanyProfileWidgets().locationWidget(
                                  GlobalizationCompanyprofile.companyProfile!
                                      .companyLocation[index].addressTitle,
                                  GlobalizationCompanyprofile.companyProfile!
                                      .companyLocation[index].address,
                                  () => viewModel.openMap(
                                      GlobalizationCompanyprofile
                                          .companyProfile!
                                          .companyLocation[index]
                                          .coordinates
                                          .latitude,
                                      GlobalizationCompanyprofile
                                          .companyProfile!
                                          .companyLocation[index]
                                          .coordinates
                                          .longitude),
                                );
                              },
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: height * 0.05),
              ],
            ),
          ),
        );
      },
    );
  }
}
