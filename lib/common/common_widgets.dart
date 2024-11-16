import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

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
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
          hintText: hintText,
          filled: true,
          fillColor: searchBar,
          prefixIcon: Container(
            padding: const EdgeInsets.all(12),
            child: SvgPicture.asset("assets/svg/$icon"),
          ),
          // ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(16),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(16),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(16),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(16),
          ),
          errorStyle:
              const TextStyle(fontFamily: "Urbanist", color: Colors.red),
        ),
      ),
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
            borderSide: const BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(16),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(16),
          ),
          errorStyle:
              const TextStyle(fontFamily: "Urbanist", color: Colors.red),
        ),
      ),
    );
  }

  Widget appBar(BuildContext context, String title) {
    return AppBar(
      surfaceTintColor: Colors.white,
      leading: IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: const Icon(
          Icons.arrow_back_rounded,
          color: Colors.black,
        ),
      ),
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
}
