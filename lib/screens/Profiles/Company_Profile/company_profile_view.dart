import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/models/company_profile.dart';
import 'package:hrflex/screens/Profiles/Company_Profile/company_profile_viewModel.dart';
import 'package:hrflex/common/common_widgets.dart';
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
                          // child: CompanyProfileWidgets().editWidget(
                          //   context,
                          //   height,
                          //   width,
                          //   viewModel.formKey,
                          //   () => viewModel.pickImage(context),
                          //   viewModel,
                          // ),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 10),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                          onTap: () {
                                            Navigator.pop(context);
                                          },
                                          child:
                                              const Icon(Icons.arrow_back_ios)),
                                      Container(width: 2),
                                      const Text(
                                        "Edit Profile",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                            color: primaryLinear2),
                                      ),
                                      InkWell(
                                        onTap: () => viewModel.doneFun(context),
                                        child: Container(
                                          height: 40,
                                          width: 80,
                                          decoration: BoxDecoration(
                                              color: primaryLinear2,
                                              borderRadius:
                                                  BorderRadius.circular(24)),
                                          child: Center(
                                            child: CommonWidgets().text(
                                                text: "Done",
                                                fontSize: 14,
                                                fontweight: FontWeight.w600,
                                                color: Colors.white),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Form(
                                  key: viewModel.formKey,
                                  child: Column(
                                    children: [
                                      // Image upload, slogan, description.
                                      // Container(
                                      //   decoration: const BoxDecoration(
                                      //     shape: BoxShape.circle,
                                      //   ),
                                      //   child: Stack(
                                      //     children: [
                                      //       Container(
                                      //           height: height * 0.14,
                                      //           width: height * 0.14,
                                      //           decoration: BoxDecoration(
                                      //             color: Colors.grey.shade300,
                                      //             shape: BoxShape.circle,
                                      //             boxShadow: [
                                      //               BoxShadow(
                                      //                 blurRadius: 6,
                                      //                 color: Colors.grey.shade200,
                                      //                 offset: const Offset(1, 1),
                                      //                 spreadRadius: 1,
                                      //               ),
                                      //             ],
                                      //           ),
                                      //           child: SvgPicture.asset(
                                      //             "assets/svg/profileImg.svg",
                                      //           )),
                                      //       Positioned(
                                      //         bottom: 1,
                                      //         right: 1,
                                      //         child: Container(
                                      //           height: height * 0.035,
                                      //           width: height * 0.035,
                                      //           decoration: BoxDecoration(
                                      //               color: Colors.white,
                                      //               shape: BoxShape.circle,
                                      //               boxShadow: [CommonWidgets().shadowBorder()]),
                                      //           child: InkWell(
                                      //             onTap: fun,
                                      //             child: const Icon(
                                      //               Icons.camera_alt,
                                      //               color: primaryLinear1,
                                      //               size: 20,
                                      //             ),
                                      //           ),
                                      //         ),
                                      //       )
                                      //     ],
                                      //   ),
                                      // ),

                                      // Profile image
                                      // Align(
                                      //   alignment: Alignment.center,
                                      //   child: SizedBox(
                                      //     width: height * 0.14,
                                      //     child: Stack(
                                      //       children: [
                                      //         Stack(
                                      //           alignment: Alignment.center,
                                      //           children: [

                                      //             viewModel.imageLoading == true
                                      //                 ? const Center(
                                      //                     child: CircularProgressIndicator(),
                                      //                   )
                                      //                 : viewModel.image == null
                                      //                     ? Container(
                                      //                         height: height * 0.14,
                                      //                         width: height * 0.14,
                                      //                         // margin: EdgeInsets.all(10),
                                      //                         decoration: BoxDecoration(
                                      //                           shape: BoxShape.circle,
                                      //                           color: Colors.grey.shade300,
                                      //                         ),
                                      //                         child: ClipOval(
                                      //                           child: CachedNetworkImage(
                                      //                             imageUrl:
                                      //                                 GlobalizationCompanyprofile
                                      //                                         .companyProfile!
                                      //                                         .companyImgUrl ??
                                      //                                     "",
                                      //                             placeholder: (context, url) =>
                                      //                                 CircularProgressIndicator(),
                                      //                             fit: BoxFit.fill,
                                      //                           ),
                                      //                         ),
                                      //                       )
                                      //                     : Container(
                                      //                         height: height * 0.14,
                                      //                         width: height *
                                      //                             0.14, // Ensure the container is square
                                      //                         decoration: BoxDecoration(
                                      //                           color: Colors.grey.shade300,
                                      //                           shape: BoxShape
                                      //                               .circle, // Makes the container circular
                                      //                         ),
                                      //                         clipBehavior: Clip
                                      //                             .antiAlias, // Clip the child widget to the container shape
                                      //                         child: viewModel.Imgurl != ""
                                      //                             ? Image.file(
                                      //                                 viewModel.image!,
                                      //                                 fit: BoxFit
                                      //                                     .cover, // Ensures the image covers the circular area
                                      //                               )
                                      //                             : Container(
                                      //                                 decoration: BoxDecoration(
                                      //                                   shape: BoxShape
                                      //                                       .circle, // Makes the container circular
                                      //                                 ),
                                      //                                 clipBehavior: Clip.antiAlias,
                                      //                                 child: Image.network(
                                      //                                     fit: BoxFit.cover,
                                      //                                     viewModel.Imgurl),
                                      //                               ),
                                      //                       ),
                                      //           ],
                                      //         ),
                                      //         Positioned(
                                      //           bottom: 1,
                                      //           right: 1,
                                      //           child: Container(
                                      //             height: height * 0.035,
                                      //             width: height * 0.035,
                                      //             decoration: BoxDecoration(
                                      //                 color: Colors.white,
                                      //                 shape: BoxShape.circle,
                                      //                 boxShadow: [CommonWidgets().shadowBorder()]),
                                      //             child: InkWell(
                                      //               onTap: () => viewModel.pickImage(context),
                                      //               child: const Icon(
                                      //                 Icons.camera_alt,
                                      //                 color: primaryLinear1,
                                      //                 size: 20,
                                      //               ),
                                      //             ),
                                      //           ),
                                      //         )
                                      //       ],
                                      //     ),
                                      //   ),
                                      // ),
                                      // SizedBox(height: height * 0.02),

                                      Stack(
                                        children: [
                                          Container(
                                            height: height * 0.14,
                                            decoration: BoxDecoration(
                                              color: Colors.grey,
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
                                            child: Stack(
                                              children: [
                                                viewModel.Imgurl == ""
                                                    ? Container(
                                                        height: height * 0.14,
                                                        width: height * 0.14,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors
                                                              .grey.shade300,
                                                          shape:
                                                              BoxShape.circle,
                                                          boxShadow: [
                                                            BoxShadow(
                                                              blurRadius: 6,
                                                              color: Colors.grey
                                                                  .shade200,
                                                              offset:
                                                                  const Offset(
                                                                      1, 1),
                                                              spreadRadius: 1,
                                                            ),
                                                          ],
                                                        ),
                                                        child: SvgPicture.asset(
                                                          "assets/svg/profileImg.svg",
                                                        ))
                                                    : Container(
                                                        height: height * 0.14,
                                                        width: height * 0.14,
                                                        // margin: EdgeInsets.all(10),
                                                        decoration:
                                                            BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                          color: Colors
                                                              .grey.shade300,
                                                        ),
                                                        child: ClipOval(
                                                          child:
                                                              CachedNetworkImage(
                                                            imageUrl: viewModel
                                                                .Imgurl,
                                                            placeholder: (context,
                                                                    url) =>
                                                                const CircularProgressIndicator(),
                                                            fit: BoxFit.fill,
                                                          ),
                                                        ),
                                                      )
                                              ],
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 1,
                                            right: 1,
                                            child: Container(
                                              height: height * 0.035,
                                              width: height * 0.035,
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                  boxShadow: [
                                                    CommonWidgets()
                                                        .shadowBorder()
                                                  ]),
                                              child: InkWell(
                                                onTap: () async {
                                                  await viewModel
                                                      .pickImage(context);
                                                  viewModel.notifyListeners();
                                                },
                                                child: const Icon(
                                                  Icons.camera_alt,
                                                  color: primaryLinear1,
                                                  size: 20,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      CommonWidgets().Input(
                                          icon: "",
                                          height: height,
                                          width: width,
                                          fun: viewModel.validateCompanyName,
                                          controller: viewModel.companyName,
                                          hintText: "Company Name",
                                          keyboardType: TextInputType.text,
                                          verticalPadding: 10),
                                      SizedBox(height: height * 0.02),

                                      CommonWidgets().Input(
                                          icon: "",
                                          height: height,
                                          width: width,
                                          fun: viewModel.validateSlogan,
                                          controller: viewModel.companySlogan,
                                          hintText: "Company Slogan",
                                          keyboardType: TextInputType.text,
                                          verticalPadding: 10),

                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal: width * 0.06,
                                            vertical: height * 0.02),
                                        child: SizedBox(
                                          height: height *
                                              0.3, // Set your custom height here
                                          child: TextFormField(
                                            controller:
                                                viewModel.companyDescription,
                                            validator:
                                                viewModel.validateDescription,
                                            maxLines: null,
                                            expands: true,
                                            keyboardType:
                                                TextInputType.multiline,
                                            decoration:
                                                CommonWidgets().inputDecoration(
                                              "Enter Description",
                                              "",
                                              10,
                                              height * 0.025,
                                              width * 0.04,
                                            ),
                                            textInputAction:
                                                TextInputAction.newline,
                                            style:
                                                const TextStyle(fontSize: 15.0),
                                            textAlignVertical:
                                                TextAlignVertical.top,
                                          ),
                                        ),
                                      ),

                                      const Divider(),
                                      // Company details
                                      SizedBox(height: height * 0.02),

                                      CommonWidgets().Input(
                                          icon: "website.svg",
                                          height: height,
                                          width: width,
                                          fun: viewModel.validateUrl,
                                          controller: viewModel.websiteLinek,
                                          hintText: "Website link",
                                          keyboardType: TextInputType.text,
                                          verticalPadding: 10),
                                      SizedBox(height: height * 0.02),

                                      CommonWidgets().Input(
                                          icon: "phone.svg",
                                          height: height,
                                          width: width,
                                          fun: (p0) {},
                                          controller: TextEditingController(),
                                          hintText: "Phone",
                                          keyboardType: TextInputType.phone,
                                          verticalPadding: 10),
                                      SizedBox(height: height * 0.02),

                                      CommonWidgets().Input(
                                          icon: "email.svg",
                                          height: height,
                                          width: width,
                                          suffixIconheight: 10,
                                          fun: viewModel.validateEmail,
                                          controller: viewModel.email,
                                          hintText: "Email",
                                          keyboardType:
                                              TextInputType.emailAddress,
                                          verticalPadding: 10),
                                      SizedBox(height: height * 0.02),

                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal: width * 0.06),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            CommonWidgets().Input(
                                                icon: "",
                                                height: height,
                                                suffixIconheight: 1,
                                                width: width * 0.45,
                                                fun: viewModel
                                                    .validateMinEmployee,
                                                controller:
                                                    viewModel.minEmployee,
                                                hintText: "min Employees",
                                                keyboardType:
                                                    TextInputType.number,
                                                verticalPadding: 10),
                                            CommonWidgets().Input(
                                                icon: "",
                                                suffixIconheight: 8,
                                                height: height,
                                                width: width * 0.45,
                                                fun: viewModel
                                                    .validateMaxEmployee,
                                                controller:
                                                    viewModel.maxEmployee,
                                                hintText: "max Employees",
                                                keyboardType:
                                                    TextInputType.number,
                                                verticalPadding: 10),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: height * 0.02),

                                      CommonWidgets().Input(
                                          icon: "office.svg",
                                          height: height,
                                          width: width,
                                          fun: viewModel.validateHeadquarters,
                                          controller: viewModel.headQuaters,
                                          hintText: "Head Quaters",
                                          keyboardType: TextInputType.name,
                                          verticalPadding: 10),
                                      SizedBox(height: height * 0.02),
                                      const Divider(),
                                      // social media add
                                      SizedBox(height: height * 0.02),
                                      CommonWidgets().Input(
                                          icon: "social_icon/linkedin.svg",
                                          height: height,
                                          width: width,
                                          suffixIconheight: 10,
                                          fun: viewModel.validateLinkedIn,
                                          controller: viewModel.linkedInLink,
                                          hintText: "Add LinkIn Link",
                                          keyboardType: TextInputType.text,
                                          verticalPadding: 10),
                                      SizedBox(height: height * 0.02),
                                      CommonWidgets().Input(
                                          icon: "social_icon/github.svg",
                                          height: height,
                                          suffixIconheight: 10,
                                          width: width,
                                          fun: viewModel.validateGitHub,
                                          controller: viewModel.githubLink,
                                          hintText: "Add Instagram Link",
                                          keyboardType: TextInputType.text,
                                          verticalPadding: 10),
                                      SizedBox(height: height * 0.02),
                                      CommonWidgets().Input(
                                          icon: "social_icon/twitter.svg",
                                          height: height,
                                          suffixIconheight: 10,
                                          width: width,
                                          fun: viewModel.validateTwitter,
                                          controller: viewModel.twitterLink,
                                          hintText: "Add Instagram Link",
                                          keyboardType: TextInputType.text,
                                          verticalPadding: 10),
                                      SizedBox(height: height * 0.02),
                                      CommonWidgets().Input(
                                          suffixIconheight: 10,
                                          icon: "social_icon/facebook.svg",
                                          height: height,
                                          width: width,
                                          fun: viewModel.validateFacebook,
                                          controller: viewModel.facebookLink,
                                          hintText: "Add  Link",
                                          keyboardType: TextInputType.text,
                                          verticalPadding: 10),
                                      SizedBox(height: height * 0.02),
                                      CommonWidgets().Input(
                                          suffixIconheight: 10,
                                          icon: "social_icon/instagram.svg",
                                          height: height,
                                          width: width,
                                          fun: viewModel.validateInstagram,
                                          controller: viewModel.instagramLink,
                                          hintText: "Add  Link",
                                          keyboardType: TextInputType.text,
                                          verticalPadding: 10),
                                      SizedBox(height: height * 0.02),
                                    ],
                                  ),
                                ),
                              ],
                            ),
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
          body: Stack(
            children: [
              SingleChildScrollView(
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
                              child: Stack(
                                children: [
                                  Container(
                                    height: height * 0.14,
                                    decoration: BoxDecoration(
                                      color: Colors.grey,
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
                                    child: GlobalizationCompanyprofile
                                                .companyProfile
                                                ?.companyImgUrl ==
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
                                            clipBehavior: Clip.antiAlias,
                                            child: CachedNetworkImage(
                                              imageUrl:
                                                  GlobalizationCompanyprofile
                                                          .companyProfile
                                                          ?.companyImgUrl ??
                                                      "",
                                              placeholder: (context, url) =>
                                                  const CircularProgressIndicator(),
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                  ),
                                  // viewModel.imageLoading == true
                                  //     ? const CircularProgressIndicator()
                                  //     : GlobalizationCompanyprofile
                                  //                 .companyProfile
                                  //                 ?.companyImgUrl ==
                                  //             ""
                                  //         ? SvgPicture.asset(
                                  //             "assets/svg/profileImg.svg",
                                  //           )
                                  //         : ClipOval(
                                  //             child: CachedNetworkImage(
                                  //               imageUrl:
                                  //                   GlobalizationCompanyprofile
                                  //                           .companyProfile
                                  //                           ?.companyImgUrl ??
                                  //                       "",
                                  //               placeholder: (context, url) =>
                                  //                   const CircularProgressIndicator(),
                                  //               fit: BoxFit.fill,
                                  //             ),
                                  //           ),
                                  // SvgPicture.asset(
                                  //   "assets/svg/profileImg.svg",
                                  // ),
                                ],
                              )),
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
                                          GlobalizationCompanyprofile
                                                  .companyProfile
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
                                          GlobalizationCompanyprofile
                                                  .companyProfile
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
                                          GlobalizationCompanyprofile
                                                  .companyProfile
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
                                          GlobalizationCompanyprofile
                                                  .companyProfile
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
                                          GlobalizationCompanyprofile
                                                  .companyProfile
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
                            padding: const EdgeInsets.only(
                                left: 10, right: 10, top: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white,
                                boxShadow: [CommonWidgets().shadowBorder()]),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ...List.generate(
                                  GlobalizationCompanyprofile.companyProfile
                                          ?.companyLocation.length ??
                                      0,
                                  (index) {
                                    return CompanyProfileWidgets()
                                        .locationWidget(
                                      GlobalizationCompanyprofile
                                          .companyProfile!
                                          .companyLocation[index]
                                          .addressTitle,
                                      GlobalizationCompanyprofile
                                          .companyProfile!
                                          .companyLocation[index]
                                          .address,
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
              viewModel.isLoading == true
                  ? CommonWidgets().loadingAnimation(height, width)
                  : Container(),
            ],
          ),
        );
      },
    );
  }
}
