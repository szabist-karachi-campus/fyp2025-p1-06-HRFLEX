import 'package:flutter/material.dart';

class EmployeeWidget {
  Widget Input(
    // String icon,
    double height,
    double width,
    // String? Function(String?) NameValidator,
    // String? Function(String?) emailValidator,
    // TextEditingController name,
    // TextEditingController email,
  ) {
    return SizedBox(
      width: width * 0.88,
      child: TextFormField(
        // controller: icon == "Profile" ? name : email,
        // validator: icon == "Profile" ? NameValidator : emailValidator,
        // autofillHints: [
        //   icon == "Profile" ? AutofillHints.name : AutofillHints.email
        // ],
        // keyboardType:
        //     icon == "Profile" ? TextInputType.name : TextInputType.emailAddress,
        style: TextStyle(
          fontFamily: "Urbanist",
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 18),
          // hintText: icon == "Profile" ? "Enter your Name" : "Enter your Email",
          filled: true,
          // fillColor: searchBar,
          // prefixIcon: Container(
          //   padding: EdgeInsets.all(12),
          //   child: SvgPicture.asset(
          //     "assets/svg/icons/$icon.svg",
          //   ),
          // ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(16),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(16),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(16),
          ),
          errorStyle: TextStyle(fontFamily: "Urbanist", color: Colors.red),
        ),
      ),
    );
  }
}
