import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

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
      required Color color}) {
    return Text(
      text,
      maxLines: 1,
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
    return InkWell(
      onTap: fun,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: width * 0.06),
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
    );
  }

  Widget Input({
    required String icon,
    required double height,
    required double width,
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
        decoration: inputDecoration(hintText, icon, verticalPadding, 15),
      ),
    );
  }

  Widget InputChange({
    required String icon,
    required double height,
    required double width,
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
        decoration: inputDecoration(hintText, icon, verticalPadding, 15),
      ),
    );
  }

  InputDecoration inputDecoration(
      String hintText, String icon, double vertical, double horizontal) {
    return InputDecoration(
      hintStyle: TextStyle(color: Colors.black38),
      contentPadding:
          EdgeInsets.symmetric(vertical: vertical, horizontal: horizontal),
      hintText: hintText,
      filled: true,
      fillColor: searchBar,
      prefixIcon: icon == ""
          ? null
          : Container(
              padding: const EdgeInsets.all(12),
              child: SvgPicture.asset("assets/svg/$icon"),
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
        autofillHints: [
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
                          child: const Text(
                            "Select Designation",
                            style: TextStyle(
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

  BoxShadow shadowBorder() {
    return BoxShadow(
      blurRadius: 8,
      color: Colors.grey.shade300,
      offset: Offset(1, 1),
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

  Widget appBarProfile(double width, double height,
      GlobalKey<ScaffoldState> scaffoldKey, String page) {
    return AppBar(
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
        page == "DashboardEmployeeView"
            ? Container(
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
              )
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
          : Container(),
    );
  }
}
