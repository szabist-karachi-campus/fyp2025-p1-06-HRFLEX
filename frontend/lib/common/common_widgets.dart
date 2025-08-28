import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/task.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:hrflex/screens/company_home/dashboard/dashboard_widget.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:hrflex/services/notification_service.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/local_notification.dart';
import '../services/local_notification_service.dart';
import 'apptheme.dart';

class CommonWidgets {
  Widget AppLogo(double top, double bottom) {
    return Padding(
      padding: EdgeInsets.only(top: top, bottom: bottom),
      child: Align(
          alignment: Alignment.center,
          child: SvgPicture.asset(
            "assets/svg/logo.svg",
            height: 85,
          )),
    );
  }

  Widget text(
      {required text,
      required double fontSize,
      required FontWeight fontweight,
      required Color color,
      int maxLine = 1}) {
    return Text(
      text,
      maxLines: maxLine,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: fontSize,
        fontFamily: "urbanist",
        fontWeight: fontweight,
        color: color,
      ),
    );
  }

  Widget italicText(
      {required text,
      required double fontSize,
      required FontWeight fontweight,
      required Color color}) {
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontStyle: FontStyle.italic,
        fontSize: fontSize,
        fontFamily: "urbanist",
        fontWeight: fontweight,
        color: color,
      ),
    );
  }

  Widget PrimaryButton(
    double height,
    double width,
    String title,
    Color bgcolor,
    Color textcolor,
    VoidCallback fun,
  ) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
      child: InkWell(
        onTap: fun,
        child: Container(
          height: height,
          width: double.infinity,
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(32)),
              color: bgcolor),
          child: Center(
              child: Text(
            title,
            style: TextStyle(
                color: textcolor,
                fontFamily: "Urbanisyt",
                fontSize: 16,
                fontWeight: FontWeight.w500),
          )),
        ),
      ),
    );
  }

  Widget Input({
    required String icon,
    required double height,
    required double width,
    double? suffixIconheight,
    required String? Function(String?) fun,
    required TextEditingController controller,
    required String hintText,
    required TextInputType keyboardType,
    required double verticalPadding,
  }) {
    return SizedBox(
      width: width * 0.88,
      child: TextFormField(
        controller: controller,
        validator: fun,
        keyboardType: keyboardType,
        style: const TextStyle(
          fontFamily: "Urbanist",
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        decoration: inputDecoration(
            hintText, icon, suffixIconheight, verticalPadding, 15),
      ),
    );
  }

  Widget InputChange({
    required String icon,
    required double height,
    required double width,
    double? prefixIconHeight,
    required String? Function(String?) fun,
    required TextEditingController controller,
    required String hintText,
    required TextInputType keyboardType,
    required double verticalPadding,
  }) {
    return SizedBox(
      width: width * 0.88,
      child: TextFormField(
        controller: controller,
        onChanged: fun,
        keyboardType: keyboardType,
        style: const TextStyle(
          fontFamily: "Urbanist",
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        decoration: inputDecoration(
            hintText, icon, prefixIconHeight, verticalPadding, 15),
      ),
    );
  }

  InputDecoration inputDecoration(String hintText, String icon, double? height,
      double vertical, double horizontal) {
    return InputDecoration(
      hintStyle: const TextStyle(color: Colors.black38),
      contentPadding:
          EdgeInsets.symmetric(vertical: vertical, horizontal: horizontal),
      hintText: hintText,
      filled: true,
      fillColor: searchBar,
      prefixIcon: icon == ""
          ? null
          : Container(
              padding: const EdgeInsets.all(10),
              child: SvgPicture.asset(
                "assets/svg/$icon",
                height: height,
              ),
            ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(16),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(16),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.red.shade200),
        borderRadius: BorderRadius.circular(16),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.red.shade200),
        borderRadius: BorderRadius.circular(16),
      ),
      errorStyle: const TextStyle(fontFamily: "Urbanist", color: Colors.red),
    );
  }

  Widget Passwordnput({
    required double height,
    required double width,
    required String? Function(String?) fun,
    required TextEditingController controller,
    required String hintText,
    required bool obscureText,
    required VoidCallback passFun,
  }) {
    return SizedBox(
      width: width * 0.88,
      child: TextFormField(
        controller: controller,
        validator: fun,
        obscureText: obscureText,
        autofillHints: const [
          AutofillHints.password,
        ],
        keyboardType: TextInputType.visiblePassword,
        style: const TextStyle(
          fontFamily: "Urbanist",
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
          hintText: hintText,
          filled: true,
          fillColor: searchBar,
          suffixIcon: IconButton(
            onPressed: passFun,
            icon: obscureText == false
                ? SvgPicture.asset("assets/svg/eye_open.svg")
                : SvgPicture.asset("assets/svg/eye_close.svg"),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(16),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(16),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red.shade200),
            borderRadius: BorderRadius.circular(16),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red.shade200),
            borderRadius: BorderRadius.circular(16),
          ),
          errorStyle:
              const TextStyle(fontFamily: "Urbanist", color: Colors.red),
        ),
      ),
    );
  }

  Widget shadowAppBar(BuildContext context, String title) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 15,
      shadowColor: Colors.grey.withOpacity(0.1),
      surfaceTintColor: Colors.white,
      leading: IconButton(
        onPressed: () => Navigator.pop(context, true),
        icon: const Icon(
          Icons.arrow_back_rounded,
          color: Colors.black,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
            color: primaryLinear2,
            fontFamily: "Urbanist",
            fontWeight: FontWeight.w700,
            fontSize: 24),
      ),
    );
  }

  Widget appBar(BuildContext context, String title, bool isLeading) {
    return AppBar(
      surfaceTintColor: Colors.white,
      leading: isLeading == true
          ? IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(
                Icons.arrow_back_rounded,
                color: Colors.black,
              ),
            )
          : Container(),
      backgroundColor: Colors.white,
      title: Text(
        title,
        style: const TextStyle(
            color: primaryLinear2,
            fontFamily: "Urbanist",
            fontWeight: FontWeight.w700,
            fontSize: 24),
      ),
    );
  }

  Widget appBarwithSuffix(
      BuildContext context, String title, Widget leadingIcon, Widget icon) {
    return AppBar(
      elevation: 15,
      shadowColor: Colors.grey.withOpacity(0.1),
      surfaceTintColor: Colors.white,
      leading: leadingIcon,
      backgroundColor: Colors.white,
      title: Text(
        title,
        style: const TextStyle(
            color: primaryLinear2,
            fontFamily: "Urbanist",
            fontWeight: FontWeight.w700,
            fontSize: 24),
      ),
      actions: [icon],
    );
  }

  Widget titleAppBar(BuildContext context, String title) {
    return AppBar(
      surfaceTintColor: Colors.white,
      backgroundColor: Colors.white,
      title: Text(
        title,
        style: const TextStyle(
            color: primaryLinear2,
            fontFamily: "Urbanist",
            fontWeight: FontWeight.w700,
            fontSize: 24),
      ),
    );
  }

  void snackBar(String message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating, // Make it float to apply margin
        margin: const EdgeInsets.symmetric(
            horizontal: 80, vertical: 10), // Adjust width and position
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        content: Text(
          textAlign: TextAlign.center,
          message,
        )));
  }

  void successSnackBar(String message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating, // Make it float to apply margin
        margin: const EdgeInsets.symmetric(
            horizontal: 80, vertical: 10), // Adjust width and position
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        content: Text(
          textAlign: TextAlign.center,
          message,
        )));
  }

  Widget loadingAnimation(double height, double width) {
    return Container(
      height: height,
      width: width,
      color: Colors.black26,
      child: Center(
        child: Container(
          height: height * 0.08,
          width: height * 0.08,
          decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    blurRadius: 15,
                    offset: Offset(1, 1),
                    spreadRadius: 1,
                    color: Colors.grey),
              ],
              borderRadius: BorderRadius.all(Radius.circular(16))),
          child:
              LoadingAnimationWidget.hexagonDots(color: Colors.black, size: 40),
        ),
      ),
    );
  }

  Widget LOADING(double height, double width) {
    return Container(
      height: height * 0.08,
      width: height * 0.08,
      decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                blurRadius: 15,
                offset: Offset(1, 1),
                spreadRadius: 1,
                color: Colors.grey),
          ],
          borderRadius: BorderRadius.all(Radius.circular(16))),
      child: LoadingAnimationWidget.hexagonDots(color: Colors.black, size: 40),
    );
  }

  Widget bottomSheetTextWidget(
      BuildContext context,
      double height,
      double width,
      String bottomSheetTitle,
      List<String> options,
      String selectedValue,
      Function(String) fun) {
    return Container(
      height: height * 0.065,
      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
      width: width,
      decoration: BoxDecoration(
          color: searchBar,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200)),
      child: InkWell(
        onTap: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Container(
                  width: double.infinity,
                  height: height * 0.3,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32)),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                              left: width * 0.06,
                              right: width * 0.06,
                              top: height * 0.025),
                          child: Text(
                            bottomSheetTitle,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontFamily: "Urbanist",
                                fontSize: 18,
                                color: Colors.black),
                          ),
                        ),
                        Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: width * 0.06),
                          child: Divider(
                            color: borderColor_nonActive,
                            height: height * 0.02,
                          ),
                        ),
                        ...options.map((options) {
                          return Column(
                            children: [
                              InkWell(
                                onTap: () => fun(options),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: height * 0.02),
                                  child: Text(
                                    options,
                                    style: const TextStyle(
                                        fontFamily: "Urbanist",
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                  ));
            },
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(selectedValue,
                  style: const TextStyle(
                      fontFamily: "Urbanist",
                      fontSize: 14,
                      fontWeight: FontWeight.w600)),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              child: SvgPicture.asset("assets/svg/arrow_down.svg"),
            ),
          ],
        ),
      ),
    );
  }

  void bottomSheet(
      BuildContext context,
      double height,
      double width,
      String bottomSheetTitle,
      List<String> options,
      String selectedValue,
      Function(String) fun) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
            width: double.infinity,
            height: height * 0.3,
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(32)),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        left: width * 0.06,
                        right: width * 0.06,
                        top: height * 0.025),
                    child: Text(
                      bottomSheetTitle,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontFamily: "Urbanist",
                          fontSize: 18,
                          color: Colors.black),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                    child: Divider(
                      color: borderColor_nonActive,
                      height: height * 0.02,
                    ),
                  ),
                  ...options.map((options) {
                    return Column(
                      children: [
                        InkWell(
                          onTap: () => fun(options),
                          child: Padding(
                            padding:
                                EdgeInsets.symmetric(vertical: height * 0.02),
                            child: Text(
                              options,
                              style: const TextStyle(
                                  fontFamily: "Urbanist",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14),
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ));
      },
    );
  }

  BoxShadow shadowBorder() {
    return BoxShadow(
      blurRadius: 8,
      color: Colors.grey.shade300,
      offset: const Offset(1, 1),
      spreadRadius: 2,
    );
  }

  Widget circularProgressIndecator() {
    return const CircularProgressIndicator(
      backgroundColor: Colors.white,
      color: Colors.black,
      strokeCap: StrokeCap.round,
      strokeWidth: 2.5,
    );
  }

  Widget genderSelectionWidget(
      BuildContext context,
      double height,
      double width,
      String gender,
      Color maleGender,
      Color femaleGender,
      VoidCallback funMale,
      VoidCallback funFemale) {
    return Container(
      height: height * 0.065,
      width: width * 0.4,
      decoration: BoxDecoration(
          color: searchBar,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200)),
      child: InkWell(
        onTap: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return InkWell(
                onTap: funMale,
                child: Container(
                    width: double.infinity,
                    height: height * 0.25,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          height: 160,
                          width: 130,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: maleGender)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              SvgPicture.asset(
                                "assets/svg/male.svg",
                                height: 120,
                                color: maleGender,
                              ),
                              CommonWidgets().text(
                                text: "Male",
                                fontSize: 16,
                                fontweight: FontWeight.w700,
                                color: maleGender,
                              )
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: funFemale,
                          child: Container(
                            height: 160,
                            width: 130,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: femaleGender)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                SvgPicture.asset(
                                  "assets/svg/female.svg",
                                  height: 110,
                                  color: femaleGender,
                                ),
                                CommonWidgets().text(
                                  text: "Female",
                                  fontSize: 16,
                                  fontweight: FontWeight.w700,
                                  color: femaleGender,
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    )),
              );
            },
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(gender,
                  style: const TextStyle(
                      fontFamily: "Urbanist",
                      fontSize: 14,
                      fontWeight: FontWeight.w600)),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              child: SvgPicture.asset("assets/svg/arrow_down.svg"),
            ),
          ],
        ),
      ),
    );
  }

  Widget appBarProfile(
    double width,
    double height,
    GlobalKey<ScaffoldState> scaffoldKey,
    String page,
    String title,
    NotificationService notificationService,
  ) {
    return AppBar(
        backgroundColor: Colors.white,
        elevation: 18,
        shadowColor: Colors.grey.withOpacity(0.1),
        surfaceTintColor: Colors.white,
        leading: Row(
          children: [
            SizedBox(width: width * 0.02),
            SizedBox(
              height: height * 0.05,
              width: height * 0.05,
              child: InkWell(
                onTap: () => scaffoldKey.currentState?.openDrawer(),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade300,
                  ),
                  child: ClipOval(
                    child: page == "company"
                        ? GlobalizationCompanyprofile
                                    .companyProfile?.companyImgUrl ==
                                ""
                            ? SvgPicture.asset("assets/svg/profileImg.svg")
                            : CachedNetworkImage(
                                imageUrl: GlobalizationCompanyprofile
                                        .companyProfile?.companyImgUrl ??
                                    "",
                                placeholder: (context, url) =>
                                    const CircularProgressIndicator(),
                                fit: BoxFit.cover,
                              )
                        : GlobalizationProfile
                                    .Empprofile!.profile.profile_image! ==
                                ""
                            ? SvgPicture.asset("assets/svg/profileImg.svg")
                            : CachedNetworkImage(
                                imageUrl: GlobalizationProfile
                                    .Empprofile!.profile.profile_image!,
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
          page == "DashboardEmployeeView"
              ? StreamBuilder<List<LocalNotification>>(
                  stream: notificationService.notificationsStream,
                  builder: (context, snapshot) {
                    final notifications = snapshot.data ?? [];
                    final unreadCount =
                        notifications.where((n) => !n.isRead).length;

                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, "/notification_screen");
                      },
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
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
                              child: SvgPicture.asset(
                                  "assets/svg/notification.svg"),
                            ),
                          ),

                          // 🔴 Only show red dot if unread notifications exist
                          if (unreadCount > 0)
                            Positioned(
                              top: 4,
                              right: 6,
                              child: Container(
                                height: 10,
                                width: 10,
                                decoration: const BoxDecoration(
                                  color: primaryLinear1,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                )
              : page == "AllEmployee"
                  ? Container()
                  : page == "company"
                      ? DashboardWidget()
                          .appBarActionIcon(height, "notification")
                      : Container(),
          SizedBox(width: width * 0.04),
        ],
        title: page == "DashboardEmployeeView"
            ? Column(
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
              )
            : text(
                text: title,
                fontSize: 22,
                fontweight: FontWeight.w600,
                color: primaryLinear2));
  }

  Widget companyDrawerWidget(double width, double height, BuildContext context,
      VoidCallback logotFun) {
    return Drawer(
        backgroundColor: Colors.white,
        width: width * 0.7,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.zero)),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              Container(
                margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: Container(
                  height: height * 0.15,
                  width: width * 0.3,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: ClipOval(
                    child: GlobalizationCompanyprofile
                                .companyProfile!.companyImgUrl ==
                            ""
                        ? SvgPicture.asset("assets/svg/profileImg.svg")
                        : CachedNetworkImage(
                            imageUrl: GlobalizationCompanyprofile
                                    .companyProfile?.companyImgUrl ??
                                "",
                            placeholder: (context, url) =>
                                const CircularProgressIndicator(),
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
              ),
              SizedBox(
                height: height * 0.01,
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: CommonWidgets().text(
                    text: GlobalizationCompanyprofile
                            .companyProfile?.companyName ??
                        "",
                    fontSize: 20,
                    fontweight: FontWeight.w600,
                    color: Colors.black),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: CommonWidgets().text(
                    text:
                        GlobalizationCompanyprofile.companyProfile?.email ?? "",
                    fontSize: 14,
                    fontweight: FontWeight.w500,
                    color: Colors.black),
              ),
              const Divider(),
              SizedBox(height: height * 0.01),
              Column(children: [
                // recruitment
                drawerButtons(
                  width: width,
                  height: height,
                  leadingSvg: "recruitment",
                  title: "New Recruitment",
                  ontap: () {
                    Navigator.pushNamed(context, "/new_recruitment",
                        arguments: {'role': 'company'});
                  },
                ),

                drawerButtons(
                  width: width,
                  height: height,
                  svgheight: 22,
                  leadingSvg: "task",
                  title: "Tasks",
                  ontap: () {
                    Navigator.pushNamed(context, "/create_task",
                        arguments: {'task': null});
                  },
                ),

                drawerButtons(
                  width: width,
                  height: height,
                  leadingSvg: "inventory",
                  title: "Inventory",
                  ontap: () {
                    Navigator.pushNamed(context, '/view_inventory',
                        arguments: {'role': 'company'});
                  },
                ),
                drawerButtons(
                  width: width,
                  height: height,
                  svgheight: height * 0.032,
                  leadingSvg: "ticket",
                  title: "Tickets",
                  ontap: () {
                    // Navigator.pushNamed(context, "/create_ticket");
                    Navigator.pushNamed(context, "/view_ticket",
                        arguments: {"role": "company"});
                  },
                ),

                drawerButtons(
                  width: width,
                  height: height,
                  svgheight: 22,
                  leadingSvg: "attendance",
                  title: "Attendance",
                  ontap: () {
                    Navigator.pushNamed(context, "/edit_attendance",
                        arguments: {'role': 'company'});
                  },
                ),
                drawerButtons(
                  width: width,
                  height: height,
                  svgheight: 22,
                  leadingSvg: "logout",
                  title: "Logout",
                  ontap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('Confirm Logout'),
                          content:
                              const Text('Are you sure you want to log out?'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text('Cancel'),
                            ),
                            ElevatedButton(
                              onPressed: logotFun,
                              child: const Text('Logout'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ]),
            ],
          ),
        ));
  }

  Widget drawerWidget(double width, double height, BuildContext context) {
    return Drawer(
        backgroundColor: Colors.white,
        width: width * 0.7,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.zero)),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              Container(
                margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: InkWell(
                  onTap: () => log(
                      GlobalizationProfile.Empprofile!.profile.joining_date!),
                  child: Container(
                    height: height * 0.15,
                    width: width * 0.3,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: GlobalizationProfile
                                  .Empprofile!.profile.profile_image! ==
                              ""
                          ? SvgPicture.asset("assets/svg/profileImg.svg")
                          : CachedNetworkImage(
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
              SizedBox(
                height: height * 0.01,
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: CommonWidgets().text(
                    text: GlobalizationProfile.Empprofile!.overview.name,
                    fontSize: 20,
                    fontweight: FontWeight.w600,
                    color: Colors.black),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: CommonWidgets().text(
                    text: GlobalizationProfile.Empprofile!.overview.email,
                    fontSize: 14,
                    fontweight: FontWeight.w500,
                    color: Colors.black),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: Row(
                  children: [
                    CommonWidgets().text(
                        text: GlobalizationProfile.Empprofile!.profile.jobTitle,
                        fontSize: 14,
                        fontweight: FontWeight.w500,
                        color: Colors.black),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: CommonWidgets().text(
                    text:
                        "Joined at: ${DateFormat('dd-MMMM-yyyy').format(DateTime.parse(GlobalizationProfile.Empprofile!.profile.joining_date!))}",
                    fontSize: 14,
                    fontweight: FontWeight.w500,
                    color: Colors.black),
              ),
              SizedBox(height: height * 0.01),
              const Divider(),
              SizedBox(height: height * 0.01),
              GlobalizationEmployee.employee!.role == "employee"
                  ? Column(
                      children: [
                        // Tasks
                        drawerButtons(
                          width: width,
                          height: height,
                          svgheight: 22,
                          leadingSvg: "task",
                          title: "Tasks",
                          ontap: () {
                            Navigator.pushNamed(context, "/create_task",
                                arguments: {'task': null});
                          },
                        ),

                        // Request Leave
                        drawerButtons(
                          width: width,
                          height: height,
                          svgheight: 22,
                          leadingSvg: "leave_request",
                          title: "Request Leave",
                          ontap: () {
                            Navigator.pushNamed(context, "/all_request_leave");
                          },
                        ),
                        // ticketing
                        drawerButtons(
                          width: width,
                          height: height,
                          svgheight: height * 0.032,
                          leadingSvg: "ticket",
                          title: "Tickets",
                          ontap: () {
                            // Navigator.pushNamed(context, "/create_ticket");
                            Navigator.pushNamed(context, "/view_ticket",
                                arguments: {"role": "employee"});
                          },
                        ),
                        // view assigned inventory
                        drawerButtons(
                          width: width,
                          height: height,
                          leadingSvg: "inventory",
                          title: "Assigned Invenotry",
                          ontap: () {
                            Navigator.pushNamed(
                                context, "/view_assigned_inventory",
                                arguments: {'role': 'employee'});
                          },
                        ),
                        // logout
                        drawerButtons(
                          width: width,
                          height: height,
                          svgheight: height * 0.032,
                          leadingSvg: "logout",
                          title: "Logout",
                          ontap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: const Text('Confirm Logout'),
                                  content: const Text(
                                      'Are you sure you want to log out?'),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text('Cancel'),
                                    ),
                                    ElevatedButton(
                                      onPressed: () async {
                                        await AuthRepository()
                                            .removeEmployeePlayerId(
                                                GlobalizationEmployee
                                                        .employee?.id ??
                                                    "");
                                        SharedPreferences _prefs =
                                            await SharedPreferences
                                                .getInstance();

                                        _prefs.remove('employeeLogIn');
                                        Navigator.of(context).pop();
                                        // logout
                                        GlobalizationCompany
                                            .globalizationCompanyInfoRemove();
                                        GlobalizationCompany
                                            .globalizationCompanyRemove();
                                        GlobalizationProfile
                                            .removeGlobalizationProfileEmp();
                                        GlobalizationEmployee
                                            .globalizationEmployeeRemove();

                                        LocalizationServices()
                                            .removeEmpProfile();
                                        LocalizationServices()
                                            .removeCompanyInitalInfo();
                                        LocalizationServices().removeEmployee();
                                        LocalizationServices().removeCompany();

                                        Navigator.pushNamedAndRemoveUntil(
                                            context,
                                            "/welcome",
                                            (route) => false);
                                      },
                                      child: const Text('Logout'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                      ],
                    )
                  : GlobalizationEmployee.employee!.role == "hr"
                      ? Column(
                          children: [
                            drawerButtons(
                              width: width,
                              height: height,
                              leadingSvg: "recruitment",
                              title: "New Recruitment",
                              ontap: () {
                                Navigator.pushNamed(context, "/new_recruitment",
                                    arguments: {'role': 'hr'});
                              },
                            ),
                            drawerButtons(
                              width: width,
                              height: height,
                              svgheight: 22,
                              leadingSvg: "task",
                              title: "Tasks",
                              ontap: () {
                                Navigator.pushNamed(context, "/create_task",
                                    arguments: {'task': null});
                              },
                            ),
                            // Inventory
                            drawerButtons(
                              width: width,
                              height: height,
                              svgheight: 22,
                              leadingSvg: "inventory",
                              title: "Inventory",
                              ontap: () {
                                // Navigator.pushNamed(
                                //     context, '/create_inventory');

                                Navigator.pushNamed(context, '/view_inventory',
                                    arguments: {'role': 'hr'});
                              },
                            ),

                            drawerButtons(
                              width: width,
                              height: height,
                              svgheight: height * 0.032,
                              leadingSvg: "ticket",
                              title: "Tickets",
                              ontap: () {
                                // Navigator.pushNamed(context, "/create_ticket");
                                Navigator.pushNamed(context, "/view_ticket",
                                    arguments: {"role": "hr"});
                              },
                            ),

                            drawerButtons(
                              width: width,
                              height: height,
                              svgheight: 22,
                              leadingSvg: "attendance",
                              title: "Attendance",
                              ontap: () {
                                Navigator.pushNamed(context, "/edit_attendance",
                                    arguments: {'role': 'hr'});
                              },
                            ),
                            drawerButtons(
                              width: width,
                              height: height,
                              svgheight: height * 0.029,
                              leadingSvg: "request1",
                              title: "Leave Requests",
                              ontap: () {
                                Navigator.pushNamed(context, "/all_leaves");
                              },
                            ),
                            drawerButtons(
                              width: width,
                              height: height,
                              svgheight: height * 0.032,
                              leadingSvg: "logout",
                              title: "Logout",
                              ontap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      title: const Text('Confirm Logout'),
                                      content: const Text(
                                          'Are you sure you want to log out?'),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: const Text('Cancel'),
                                        ),
                                        ElevatedButton(
                                          onPressed: () async {
                                            SharedPreferences _prefs =
                                                await SharedPreferences
                                                    .getInstance();

                                            OneSignalNotificationServices()
                                                .OneSignalLogout();
                                            await AuthRepository()
                                                .removeEmployeePlayerId(
                                                    GlobalizationEmployee
                                                            .employee?.id ??
                                                        "");
                                            _prefs.remove('employeeLogIn');
                                            Navigator.of(context).pop();
                                            // logout
                                            GlobalizationCompany
                                                .globalizationCompanyInfoRemove();
                                            GlobalizationCompany
                                                .globalizationCompanyRemove();
                                            GlobalizationProfile
                                                .removeGlobalizationProfileEmp();
                                            GlobalizationEmployee
                                                .globalizationEmployeeRemove();

                                            LocalizationServices()
                                                .removeEmpProfile();
                                            LocalizationServices()
                                                .removeCompanyInitalInfo();
                                            LocalizationServices()
                                                .removeEmployee();
                                            LocalizationServices()
                                                .removeCompany();

                                            Navigator.pushNamedAndRemoveUntil(
                                                context,
                                                "/welcome",
                                                (route) => false);
                                          },
                                          child: const Text('Logout'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            // Tasks
                            drawerButtons(
                              width: width,
                              height: height,
                              svgheight: 22,
                              leadingSvg: "task",
                              title: "Tasks",
                              ontap: () {
                                Navigator.pushNamed(context, "/create_task",
                                    arguments: {'task': null});
                              },
                            ),

                            // Inventory
                            drawerButtons(
                              width: width,
                              height: height,
                              svgheight: 22,
                              leadingSvg: "inventory",
                              title: "Inventory",
                              ontap: () {
                                // Navigator.pushNamed(
                                //     context, '/create_inventory');

                                Navigator.pushNamed(context, '/view_inventory',
                                    arguments: {'role': 'admin'});
                              },
                            ),

                            // ticketing
                            drawerButtons(
                              width: width,
                              height: height,
                              svgheight: height * 0.032,
                              leadingSvg: "ticket",
                              title: "Tickets",
                              ontap: () {
                                // Navigator.pushNamed(context, "/create_ticket");
                                Navigator.pushNamed(context, "/view_ticket",
                                    arguments: {"role": "admin"});
                              },
                            ),

                            // Request Leave
                            drawerButtons(
                              width: width,
                              height: height,
                              svgheight: 22,
                              leadingSvg: "leave_request",
                              title: "Request Leave",
                              ontap: () {
                                Navigator.pushNamed(
                                    context, "/all_request_leave");
                              },
                            ),

                            // logout
                            drawerButtons(
                              width: width,
                              height: height,
                              svgheight: height * 0.032,
                              leadingSvg: "logout",
                              title: "Logout",
                              ontap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      title: const Text('Confirm Logout'),
                                      content: const Text(
                                          'Are you sure you want to log out?'),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: const Text('Cancel'),
                                        ),
                                        ElevatedButton(
                                          onPressed: () async {
                                            SharedPreferences _prefs =
                                                await SharedPreferences
                                                    .getInstance();

                                            await AuthRepository()
                                                .removeEmployeePlayerId(
                                                    GlobalizationEmployee
                                                            .employee?.id ??
                                                        "");

                                            _prefs.remove('employeeLogIn');
                                            Navigator.of(context).pop();
                                            // logout
                                            GlobalizationCompany
                                                .globalizationCompanyInfoRemove();
                                            GlobalizationCompany
                                                .globalizationCompanyRemove();
                                            GlobalizationProfile
                                                .removeGlobalizationProfileEmp();
                                            GlobalizationEmployee
                                                .globalizationEmployeeRemove();

                                            LocalizationServices()
                                                .removeEmpProfile();
                                            LocalizationServices()
                                                .removeCompanyInitalInfo();
                                            LocalizationServices()
                                                .removeEmployee();
                                            LocalizationServices()
                                                .removeCompany();

                                            OneSignalNotificationServices()
                                                .OneSignalLogout();

                                            Navigator.pushNamedAndRemoveUntil(
                                                context,
                                                "/welcome",
                                                (route) => false);
                                          },
                                          child: const Text('Logout'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
            ],
          ),
        ));
  }

  Widget drawerButtons(
      {required double width,
      required double height,
      double? svgheight,
      IconData? leadingIcon,
      String? leadingSvg,
      required String title,
      required VoidCallback ontap}) {
    return InkWell(
      onTap: ontap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: width * 0.06),
        child: Column(
          children: [
            Row(
              children: [
                leadingIcon != null
                    ? Icon(
                        leadingIcon,
                        color: Colors.grey.shade700,
                      )
                    : SvgPicture.asset(
                        "assets/svg/$leadingSvg.svg",
                        height: svgheight,
                      ),
                SizedBox(width: width * 0.05),
                CommonWidgets().text(
                    text: title,
                    fontSize: 17,
                    fontweight: FontWeight.w500,
                    color: Colors.grey.shade700),
              ],
            ),
            SizedBox(
              height: height * 0.03,
            ),
          ],
        ),
      ),
    );
  }

  Widget taskWidget(
      BuildContext context,
      double height,
      double width,
      Task task,
      List<String> profileImages,
      VoidCallback fun,
      VoidCallback deletFun) {
    PopupMenuButton<String>(
      color: Colors.white,
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        const PopupMenuItem<String>(
          value: 'delete',
          child: Text(
            'Delete',
            style: TextStyle(
              fontFamily: "urbanist",
              fontSize: 20,
              color: Colors.black, // Text color
            ),
          ),
        ),
      ],
      icon: const Icon(Icons.more_vert),
    );

    String formattedDate =
        DateFormat("dd-MM-yyyy").format(task.taskAllDateEdited.first);
    final GlobalKey _key = GlobalKey();
    return InkWell(
      key: _key,
      onLongPress: () async {
        final RenderBox box =
            _key.currentContext!.findRenderObject() as RenderBox;
        final Offset position = box.localToGlobal(Offset.zero);
        final selected = await showMenu(
          context: context,
          color: Colors.white, // ✅ This sets the menu background
          position: RelativeRect.fromLTRB(
            position.dx,
            position.dy,
            position.dx + box.size.width,
            position.dy + box.size.height,
          ),
          items: [
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  Text(
                    'Delete',
                    style: TextStyle(
                      fontFamily: "urbanist",
                      fontSize: 15,
                      color: Colors.black, // Text color
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
        if (selected == "delete") {
          deletFun();
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: height * 0.012),
        margin: EdgeInsets.symmetric(
            horizontal: width * 0.06, vertical: height * 0.008),
        width: width,
        decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [CommonWidgets().shadowBorder()],
            borderRadius: BorderRadius.circular(16)),
        child: Column(
          children: [
            SizedBox(height: height * 0.01),
            Container(
              padding: EdgeInsets.symmetric(horizontal: width * 0.03),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonWidgets().text(
                          text: "${task.progressPercentage}%",
                          fontSize: 12,
                          fontweight: FontWeight.w700,
                          color: Colors.black),
                      Stack(
                        children: [
                          Container(
                            height: height * 0.008,
                            width: width * 0.62,
                            margin:
                                EdgeInsets.symmetric(horizontal: width * 0.02),
                            decoration: const BoxDecoration(
                                color: Color.fromRGBO(217, 217, 217, 1),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(8))),
                          ),
                          Container(
                            height: height * 0.008,
                            width: task.progressPercentage == 0
                                ? (width * 0.72) * 0
                                : (width * 0.72) *
                                    (task.progressPercentage / 100),
                            decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                    colors: [primaryLinear1, primaryLinear2]),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(8))),
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: fun,
                        child: Icon(
                          Icons.edit,
                          color: primaryLinear2,
                          size: (height * width) * 0.000055,
                        ),
                      ),
                    ],
                  ),
                  CommonWidgets().text(
                      text: task.projectName,
                      // fontSize: 22,
                      fontSize: (height * width) * 0.00006,
                      fontweight: FontWeight.w600,
                      color: Colors.black),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonWidgets().text(
                          text: task.taskAllTitle.last,
                          fontSize: 14,
                          fontweight: FontWeight.w500,
                          color: Colors.black),
                      Text(
                        "Total Edit: ${task.totalEdits}",
                        style: const TextStyle(
                          fontSize: 14,
                          fontFamily: "urbanist",
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(140, 135, 135, 1),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    task.taskAllDescription.last,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontFamily: "urbanist",
                      fontWeight: FontWeight.w500,
                      color: Color.fromRGBO(140, 135, 135, 1),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            SizedBox(height: height * 0.006),
            Row(
              children: [
                Container(
                    height: height * 0.028,
                    width: width * 0.25,
                    margin: EdgeInsets.only(left: width * 0.03),
                    decoration: BoxDecoration(
                        color: task.priority == "Low"
                            ? lowColor.withOpacity(0.24)
                            : task.priority == "Medium"
                                ? mediumColor.withOpacity(0.24)
                                : Colors.red.withOpacity(0.24),
                        borderRadius: BorderRadius.circular(4)),
                    child: Center(
                      child: CommonWidgets().text(
                          text: "${task.priority} Priority",
                          fontSize: 10,
                          fontweight: FontWeight.w600,
                          color: task.priority == "Low"
                              ? lowColor
                              : task.priority == "Medium"
                                  ? mediumColor
                                  : Colors.red),
                    )),
                SizedBox(width: width * 0.04),
                Row(
                  children: [
                    const Icon(Icons.calendar_month),
                    SizedBox(width: width * 0.02),
                    CommonWidgets().text(
                        text: formattedDate,
                        fontSize: 12,
                        fontweight: FontWeight.w600,
                        color: Colors.black),
                  ],
                ),
                SizedBox(width: width * 0.06),
                buildProfileStack(
                    height: height, width: width, profileImages: profileImages)
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildProfileStack({
  required double height,
  required double width,
  required List<String> profileImages,
}) {
  final circleSize = (height + width) * 0.018;
  final overlap = circleSize * 0.6;

  int visibleCount = 3;
  int extraCount = profileImages.length - visibleCount;

  List<Widget> stackItems = [];

  for (int i = 0; i < profileImages.length && i < visibleCount; i++) {
    stackItems.add(Positioned(
        left: i * overlap,
        child: Container(
          height: circleSize,
          width: circleSize,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: ClipOval(
            child: profileImages[i] == ""
                ? SvgPicture.asset(
                    'assets/svg/profileImg.svg',
                    fit: BoxFit.cover,
                  )
                : Image.network(profileImages[i], fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                    return SvgPicture.asset(
                      'assets/svg/profileImg.svg',
                      fit: BoxFit.cover,
                    );
                  }),
          ),
        )));
  }

  if (profileImages.length > visibleCount) {
    stackItems.add(Positioned(
      left: visibleCount * overlap,
      child: Container(
        height: circleSize,
        width: circleSize,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color.fromRGBO(62, 61, 61, 1),
        ),
        child: Center(
          child: Text(
            '+$extraCount',
            style: TextStyle(
              fontSize: circleSize * 0.4,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
      ),
    ));
  }

  double totalWidth = (profileImages.length > visibleCount
              ? visibleCount + 1
              : profileImages.length) *
          overlap +
      circleSize * 0.4;

  return SizedBox(
    height: circleSize,
    width: totalWidth,
    child: Stack(
      children: stackItems,
    ),
  );
}
