import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/models/company_profile.dart';
import 'package:hrflex/screens/Profiles/Company_Profile/company_profile_viewModel.dart';

class CompanyProfileWidgets {
  Widget socialmediaTab(
      String svgtitle, String title, String ans, VoidCallback urlFun) {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              "assets/svg/social_icon/$svgtitle.svg",
              height: 25,
            ),
            const SizedBox(width: 10),
            CommonWidgets().text(
                text: title,
                fontSize: 14,
                fontweight: FontWeight.w600,
                color: Colors.black),
            const Spacer(),
            InkWell(
              onTap: urlFun,
              child: CommonWidgets().text(
                  text: ans,
                  fontSize: 14,
                  fontweight: FontWeight.w500,
                  color: Colors.blue),
            ),
          ],
        ),
        Divider(
          color: Colors.grey.shade300,
        ),
      ],
    );
  }

  Widget locationWidget(String branch, String address, VoidCallback fun) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonWidgets().text(
            text: branch,
            fontSize: 16,
            fontweight: FontWeight.w600,
            color: Colors.black),
        CommonWidgets().text(
            text: address,
            fontSize: 14,
            fontweight: FontWeight.w500,
            color: Colors.black,
            maxLine: 10),
        const SizedBox(height: 10),
        InkWell(
          onTap: fun,
          child: CommonWidgets().text(
              text: "GET LOCATION",
              fontSize: 14,
              fontweight: FontWeight.w600,
              color: Colors.blue),
        ),
        Divider(
          color: Colors.grey.shade300,
        ),
      ],
    );
  }

//   Widget editWidget(
//     BuildContext context,
//     double height,
//     double width,
//     GlobalKey<FormState> formkey,
//     VoidCallback fun,
//     CompanyProfileViewmodel viewModel,
//   ) {
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 InkWell(
//                     onTap: () {
//                       Navigator.pop(context);
//                     },
//                     child: const Icon(Icons.arrow_back_ios)),
//                 Container(width: 2),
//                 const Text(
//                   "Edit Profile",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w600,
//                       color: primaryLinear2),
//                 ),
//                 InkWell(
//                   onTap: () {
//                     if (formkey.currentState!.validate()) {
//                       CompanyProfile companydata = CompanyProfile(
//                           companyId: GlobalizationCompanyprofile
//                               .companyProfile!.companyId,
//                           companyName: GlobalizationCompanyprofile
//                               .companyProfile!.companyName,
//                           companyImgUrl: GlobalizationCompanyprofile
//                                   .companyProfile?.companyImgUrl ??
//                               "",
//                           companySlogan: GlobalizationCompanyprofile
//                               .companyProfile!.companySlogan,
//                           companyCreatedAt: GlobalizationCompanyprofile
//                               .companyProfile!.companyCreatedAt,
//                           companyOverview: GlobalizationCompanyprofile
//                               .companyProfile!.companyOverview,
//                           companyWebsite: GlobalizationCompanyprofile
//                               .companyProfile!.companyWebsite,
//                           companyPhone: GlobalizationCompanyprofile
//                               .companyProfile!.companyPhone,
//                           email:
//                               GlobalizationCompanyprofile.companyProfile!.email,
//                           company_industry: GlobalizationCompanyprofile
//                               .companyProfile!.company_industry,
//                           companySizeMin: GlobalizationCompanyprofile
//                               .companyProfile!.companySizeMin,
//                           companySizeMax: GlobalizationCompanyprofile
//                               .companyProfile!.companySizeMax,
//                           headQuarters: GlobalizationCompanyprofile.companyProfile!.headQuarters,
//                           companyLinkedinLink: GlobalizationCompanyprofile.companyProfile!.companyLinkedinLink,
//                           companyGithubLink: GlobalizationCompanyprofile.companyProfile!.companyGithubLink,
//                           companyFacebookLink: GlobalizationCompanyprofile.companyProfile!.companyFacebookLink,
//                           companyTwitterLink: GlobalizationCompanyprofile.companyProfile!.companyTwitterLink,
//                           companyInstagramLink: GlobalizationCompanyprofile.companyProfile!.companyInstagramLink,
//                           companyLocation: GlobalizationCompanyprofile.companyProfile!.companyLocation);

//                       log(companydata.toJson().toString());
//                     } else {
//                       log("not done");
//                     }
//                   },
//                   child: Container(
//                     height: 40,
//                     width: 80,
//                     decoration: BoxDecoration(
//                         color: primaryLinear2,
//                         borderRadius: BorderRadius.circular(24)),
//                     child: Center(
//                       child: CommonWidgets().text(
//                           text: "Done",
//                           fontSize: 14,
//                           fontweight: FontWeight.w600,
//                           color: Colors.white),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ),
//           Form(
//             key: formkey,
//             child: Column(
//               children: [
//                 // Image upload, slogan, description.
//                 // Container(
//                 //   decoration: const BoxDecoration(
//                 //     shape: BoxShape.circle,
//                 //   ),
//                 //   child: Stack(
//                 //     children: [
//                 //       Container(
//                 //           height: height * 0.14,
//                 //           width: height * 0.14,
//                 //           decoration: BoxDecoration(
//                 //             color: Colors.grey.shade300,
//                 //             shape: BoxShape.circle,
//                 //             boxShadow: [
//                 //               BoxShadow(
//                 //                 blurRadius: 6,
//                 //                 color: Colors.grey.shade200,
//                 //                 offset: const Offset(1, 1),
//                 //                 spreadRadius: 1,
//                 //               ),
//                 //             ],
//                 //           ),
//                 //           child: SvgPicture.asset(
//                 //             "assets/svg/profileImg.svg",
//                 //           )),
//                 //       Positioned(
//                 //         bottom: 1,
//                 //         right: 1,
//                 //         child: Container(
//                 //           height: height * 0.035,
//                 //           width: height * 0.035,
//                 //           decoration: BoxDecoration(
//                 //               color: Colors.white,
//                 //               shape: BoxShape.circle,
//                 //               boxShadow: [CommonWidgets().shadowBorder()]),
//                 //           child: InkWell(
//                 //             onTap: fun,
//                 //             child: const Icon(
//                 //               Icons.camera_alt,
//                 //               color: primaryLinear1,
//                 //               size: 20,
//                 //             ),
//                 //           ),
//                 //         ),
//                 //       )
//                 //     ],
//                 //   ),
//                 // ),

//                 // Profile image
//                 // Align(
//                 //   alignment: Alignment.center,
//                 //   child: SizedBox(
//                 //     width: height * 0.14,
//                 //     child: Stack(
//                 //       children: [
//                 //         Stack(
//                 //           alignment: Alignment.center,
//                 //           children: [

//                 //             viewModel.imageLoading == true
//                 //                 ? const Center(
//                 //                     child: CircularProgressIndicator(),
//                 //                   )
//                 //                 : viewModel.image == null
//                 //                     ? Container(
//                 //                         height: height * 0.14,
//                 //                         width: height * 0.14,
//                 //                         // margin: EdgeInsets.all(10),
//                 //                         decoration: BoxDecoration(
//                 //                           shape: BoxShape.circle,
//                 //                           color: Colors.grey.shade300,
//                 //                         ),
//                 //                         child: ClipOval(
//                 //                           child: CachedNetworkImage(
//                 //                             imageUrl:
//                 //                                 GlobalizationCompanyprofile
//                 //                                         .companyProfile!
//                 //                                         .companyImgUrl ??
//                 //                                     "",
//                 //                             placeholder: (context, url) =>
//                 //                                 CircularProgressIndicator(),
//                 //                             fit: BoxFit.fill,
//                 //                           ),
//                 //                         ),
//                 //                       )
//                 //                     : Container(
//                 //                         height: height * 0.14,
//                 //                         width: height *
//                 //                             0.14, // Ensure the container is square
//                 //                         decoration: BoxDecoration(
//                 //                           color: Colors.grey.shade300,
//                 //                           shape: BoxShape
//                 //                               .circle, // Makes the container circular
//                 //                         ),
//                 //                         clipBehavior: Clip
//                 //                             .antiAlias, // Clip the child widget to the container shape
//                 //                         child: viewModel.Imgurl != ""
//                 //                             ? Image.file(
//                 //                                 viewModel.image!,
//                 //                                 fit: BoxFit
//                 //                                     .cover, // Ensures the image covers the circular area
//                 //                               )
//                 //                             : Container(
//                 //                                 decoration: BoxDecoration(
//                 //                                   shape: BoxShape
//                 //                                       .circle, // Makes the container circular
//                 //                                 ),
//                 //                                 clipBehavior: Clip.antiAlias,
//                 //                                 child: Image.network(
//                 //                                     fit: BoxFit.cover,
//                 //                                     viewModel.Imgurl),
//                 //                               ),
//                 //                       ),
//                 //           ],
//                 //         ),
//                 //         Positioned(
//                 //           bottom: 1,
//                 //           right: 1,
//                 //           child: Container(
//                 //             height: height * 0.035,
//                 //             width: height * 0.035,
//                 //             decoration: BoxDecoration(
//                 //                 color: Colors.white,
//                 //                 shape: BoxShape.circle,
//                 //                 boxShadow: [CommonWidgets().shadowBorder()]),
//                 //             child: InkWell(
//                 //               onTap: () => viewModel.pickImage(context),
//                 //               child: const Icon(
//                 //                 Icons.camera_alt,
//                 //                 color: primaryLinear1,
//                 //                 size: 20,
//                 //               ),
//                 //             ),
//                 //           ),
//                 //         )
//                 //       ],
//                 //     ),
//                 //   ),
//                 // ),
//                 // SizedBox(height: height * 0.02),

//                 Stack(
//                   children: [
//                     Container(
//                       height: height * 0.14,
//                       decoration: BoxDecoration(
//                         color: Colors.grey,
//                         shape: BoxShape.circle,
//                         boxShadow: [
//                           BoxShadow(
//                             blurRadius: 6,
//                             color: Colors.grey.shade200,
//                             offset: const Offset(1, 1),
//                             spreadRadius: 1,
//                           ),
//                         ],
//                       ),
//                       child: Stack(
//                         children: [
//                           viewModel.Imgurl == ""
//                               ? Container(
//                                   height: height * 0.14,
//                                   width: height * 0.14,
//                                   decoration: BoxDecoration(
//                                     color: Colors.grey.shade300,
//                                     shape: BoxShape.circle,
//                                     boxShadow: [
//                                       BoxShadow(
//                                         blurRadius: 6,
//                                         color: Colors.grey.shade200,
//                                         offset: const Offset(1, 1),
//                                         spreadRadius: 1,
//                                       ),
//                                     ],
//                                   ),
//                                   child: SvgPicture.asset(
//                                     "assets/svg/profileImg.svg",
//                                   ))
//                               : Container(
//                                   height: height * 0.14,
//                                   width: height * 0.14,
//                                   // margin: EdgeInsets.all(10),
//                                   decoration: BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     color: Colors.grey.shade300,
//                                   ),
//                                   child: ClipOval(
//                                     child: CachedNetworkImage(
//                                       imageUrl: viewModel.Imgurl,
//                                       placeholder: (context, url) =>
//                                           CircularProgressIndicator(),
//                                       fit: BoxFit.fill,
//                                     ),
//                                   ),
//                                 )
//                         ],
//                       ),
//                     ),
//                     Positioned(
//                       bottom: 1,
//                       right: 1,
//                       child: Container(
//                         height: height * 0.035,
//                         width: height * 0.035,
//                         decoration: BoxDecoration(
//                             color: Colors.white,
//                             shape: BoxShape.circle,
//                             boxShadow: [CommonWidgets().shadowBorder()]),
//                         child: InkWell(
//                           onTap: () async {
//                             await viewModel.pickImage(context);
//                             viewModel.notifyListeners();
//                           },
//                           child: const Icon(
//                             Icons.camera_alt,
//                             color: primaryLinear1,
//                             size: 20,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 CommonWidgets().Input(
//                     icon: "",
//                     height: height,
//                     width: width,
//                     fun: viewModel.validateCompanyName,
//                     controller: viewModel.companyName,
//                     hintText: "Company Name",
//                     keyboardType: TextInputType.text,
//                     verticalPadding: 10),
//                 SizedBox(height: height * 0.02),

//                 CommonWidgets().Input(
//                     icon: "",
//                     height: height,
//                     width: width,
//                     fun: viewModel.validateSlogan,
//                     controller: viewModel.companySlogan,
//                     hintText: "Company Slogan",
//                     keyboardType: TextInputType.text,
//                     verticalPadding: 10),

//                 Container(
//                   margin: EdgeInsets.symmetric(
//                       horizontal: width * 0.06, vertical: height * 0.02),
//                   child: SizedBox(
//                     height: height * 0.3, // Set your custom height here
//                     child: TextFormField(
//                       controller: viewModel.companyDescription,
//                       validator: viewModel.validateDescription,
//                       maxLines: null,
//                       expands: true,
//                       keyboardType: TextInputType.multiline,
//                       decoration: CommonWidgets().inputDecoration(
//                         "Enter Description",
//                         "",
//                         10,
//                         height * 0.025,
//                         width * 0.04,
//                       ),
//                       textInputAction: TextInputAction.newline,
//                       style: const TextStyle(fontSize: 15.0),
//                       textAlignVertical: TextAlignVertical.top,
//                     ),
//                   ),
//                 ),

//                 Divider(),
//                 // Company details
//                 SizedBox(height: height * 0.02),

//                 CommonWidgets().Input(
//                     icon: "website.svg",
//                     height: height,
//                     width: width,
//                     fun: viewModel.validateUrl,
//                     controller: viewModel.websiteLinek,
//                     hintText: "Website link",
//                     keyboardType: TextInputType.text,
//                     verticalPadding: 10),
//                 SizedBox(height: height * 0.02),

//                 CommonWidgets().Input(
//                     icon: "phone.svg",
//                     height: height,
//                     width: width,
//                     fun: (p0) {},
//                     controller: TextEditingController(),
//                     hintText: "Phone",
//                     keyboardType: TextInputType.phone,
//                     verticalPadding: 10),
//                 SizedBox(height: height * 0.02),

//                 CommonWidgets().Input(
//                     icon: "email.svg",
//                     height: height,
//                     width: width,
//                     suffixIconheight: 10,
//                     fun: viewModel.validateEmail,
//                     controller: viewModel.email,
//                     hintText: "Email",
//                     keyboardType: TextInputType.emailAddress,
//                     verticalPadding: 10),
//                 SizedBox(height: height * 0.02),

//                 Container(
//                   margin: EdgeInsets.symmetric(horizontal: width * 0.06),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       CommonWidgets().Input(
//                           icon: "",
//                           height: height,
//                           suffixIconheight: 1,
//                           width: width * 0.45,
//                           fun: viewModel.validateMinEmployee,
//                           controller: viewModel.minEmployee,
//                           hintText: "min Employees",
//                           keyboardType: TextInputType.number,
//                           verticalPadding: 10),
//                       CommonWidgets().Input(
//                           icon: "",
//                           suffixIconheight: 8,
//                           height: height,
//                           width: width * 0.45,
//                           fun: viewModel.validateMaxEmployee,
//                           controller: viewModel.minEmployee,
//                           hintText: "max Employees",
//                           keyboardType: TextInputType.number,
//                           verticalPadding: 10),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: height * 0.02),

//                 CommonWidgets().Input(
//                     icon: "office.svg",
//                     height: height,
//                     width: width,
//                     fun: viewModel.validateHeadquarters,
//                     controller: viewModel.headQuaters,
//                     hintText: "Head Quaters",
//                     keyboardType: TextInputType.name,
//                     verticalPadding: 10),
//                 SizedBox(height: height * 0.02),
//                 const Divider(),
//                 // social media add
//                 SizedBox(height: height * 0.02),
//                 CommonWidgets().Input(
//                     icon: "social_icon/linkedin.svg",
//                     height: height,
//                     width: width,
//                     suffixIconheight: 10,
//                     fun: viewModel.validateLinkedIn,
//                     controller: viewModel.linkedInLink,
//                     hintText: "Add LinkIn Link",
//                     keyboardType: TextInputType.text,
//                     verticalPadding: 10),
//                 SizedBox(height: height * 0.02),
//                 CommonWidgets().Input(
//                     icon: "social_icon/github.svg",
//                     height: height,
//                     suffixIconheight: 10,
//                     width: width,
//                     fun: viewModel.validateGitHub,
//                     controller: viewModel.githubLink,
//                     hintText: "Add Instagram Link",
//                     keyboardType: TextInputType.text,
//                     verticalPadding: 10),
//                 SizedBox(height: height * 0.02),
//                 CommonWidgets().Input(
//                     icon: "social_icon/twitter.svg",
//                     height: height,
//                     suffixIconheight: 10,
//                     width: width,
//                     fun: viewModel.validateTwitter,
//                     controller: viewModel.twitterLink,
//                     hintText: "Add Instagram Link",
//                     keyboardType: TextInputType.text,
//                     verticalPadding: 10),
//                 SizedBox(height: height * 0.02),
//                 CommonWidgets().Input(
//                     suffixIconheight: 10,
//                     icon: "social_icon/facebook.svg",
//                     height: height,
//                     width: width,
//                     fun: viewModel.validateFacebook,
//                     controller: viewModel.facebookLink,
//                     hintText: "Add  Link",
//                     keyboardType: TextInputType.text,
//                     verticalPadding: 10),
//                 SizedBox(height: height * 0.02),
//                 CommonWidgets().Input(
//                     suffixIconheight: 10,
//                     icon: "social_icon/instagram.svg",
//                     height: height,
//                     width: width,
//                     fun: viewModel.validateInstagram,
//                     controller: viewModel.instagramLink,
//                     hintText: "Add  Link",
//                     keyboardType: TextInputType.text,
//                     verticalPadding: 10),
//                 SizedBox(height: height * 0.02),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
}
