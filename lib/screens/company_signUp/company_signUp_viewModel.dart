import 'dart:async';
import 'dart:developer';
import 'package:flutter/foundation.dart';

import 'package:flutter/cupertino.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/models/Company.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:hrflex/repositories/google_auth_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:hrflex/services/revenueCat_service.dart';
import 'package:stacked/stacked.dart';

class CompanySignupViewmodel extends BaseViewModel {
  TextEditingController companyName = TextEditingController();
  TextEditingController companyEmail = TextEditingController();
  TextEditingController companyPassword = TextEditingController();
  TextEditingController companyConfirmPassword = TextEditingController();
  final formKey = GlobalKey<FormState>();

  bool password_visiblity = true;
  bool Confirm_password_visiblity = true;
  bool isLoading = false;

  void passwordIsVisible() {
    password_visiblity = !password_visiblity;
    notifyListeners();
  }

  void confirmPasswordIsVisible() {
    Confirm_password_visiblity = !Confirm_password_visiblity;
    notifyListeners();
  }

  // Sign Up API CALL FUNCTION

  Future<void> SignUp(
      BuildContext context, String name, String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();
      Company company = Company(
          id: "null", Companyname: name, email: email, password: password);

      LocalizationServices().addCompany(company);
      GlobalizationCompany.company = company;

      await AuthRepository().companySignUp(company).then(
        (value) {
          if (value == true) {
            isLoading = false;
            notifyListeners();
            Navigator.of(context).pushNamed('/welcome_popUp', arguments: {
              'from': 'company_signUp',
              'to': '/company_signIn',
              'icon': 'assets/png/account_verified.png',
              'title': 'Congratulations!',
              'subtitle':
                  'Your Company has been registered.\nAn Email has sent for verification.\nRedirecting to Sign In Page'
            });
          } else {
            isLoading = false;
            notifyListeners();
            CommonWidgets().snackBar(value, context);
          }
        },
      );
    } catch (e) {
      isLoading = false;
      notifyListeners();
      log(e.toString());
      CommonWidgets().snackBar("Something went wrong", context);
    }
  }

  String? nameValidator(String? value) {
    if (value == "") {
      return "Please Enter Company Name";
    } else if (value!.length < 3) {
      return "The Company Name is too Small";
    } else {
      return null;
    }
  }

  String? emailValidator(String? value) {
    if (value!.isEmpty) {
      return "Email is required.";
    }

    // Check for the "@" symbol
    if (!value.contains('@')) {
      return "Email must contain an '@' symbol.";
    }

    final parts = value.split('@');
    if (parts.length != 2) {
      return "Email must contain only one '@' symbol.";
    }

    final username = parts[0];
    final domain = parts[1];

    // Check username part
    if (username.isEmpty) {
      return "Email must have characters before '@'.";
    }
    if (!RegExp(r'^[a-zA-Z0-9._-]+$').hasMatch(username)) {
      return "Username part of email can only contain letters, digits, dots (.), underscores (_), and hyphens (-).";
    }

    // Check domain part
    if (domain.isEmpty) {
      return "Email must have a domain after '@'.";
    }

    final domainParts = domain.split('.');

    // Domain name check
    if (domainParts.length < 2) {
      return "Email domain must contain a '.' (e.g., example.com).";
    }

    final domainName = domainParts.sublist(0, domainParts.length - 1).join(".");
    final topLevelDomain = domainParts.last;

    if (!RegExp(r'^[a-zA-Z0-9.-]+$').hasMatch(domainName)) {
      return "Domain name can only contain letters, digits, dots (.), and hyphens (-).";
    }

    // Top-level domain check
    if (topLevelDomain.length < 2 ||
        !RegExp(r'^[a-zA-Z]+$').hasMatch(topLevelDomain)) {
      return "Top-level domain must be at least 2 characters and only contain letters.";
    }

    // If all checks pass
    return null;
  }

  String? validatePassword(String? value) {
    if (value!.isEmpty) {
      return "Password is required.";
    }

    // Check for minimum length of 8 characters
    if (value.length < 8) {
      return "Password must be at least 8 characters long.";
    }

    // Check for at least one uppercase letter
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return "Password must contain at least one uppercase letter.";
    }

    // Check for at least one lowercase letter
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return "Password must contain at least one lowercase letter.";
    }

    // If all checks pass
    return null;
  }

  String? validateconfirmPassword(String? value) {
    if (value!.isEmpty) {
      return "Please confirm your password.";
    }

    if (companyPassword.text != value) {
      return "Passwords do not match.";
    }

    return null;
  }

  Future<void> googleSignInFun(BuildContext context) async {
    GoogleAuth google = GoogleAuth(
        googleSignIn: GoogleSignIn(
      clientId:
          "688865258079-e6llsgvadsla48bqv3lt5cuq6ltt1fo5.apps.googleusercontent.com",
    ));
    try {
      isLoading = true;
      notifyListeners();
      await google.signUpwithGoogle().then(
        (value) async {
          if (value == true) {
            isLoading = false;
            notifyListeners();
            final isSubscriptionActive = await RevenueCatService.isPremiumUser();
            if (!isSubscriptionActive) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/subscription_screen",
                (route) => false,
              );
            } else {
              if (GlobalizationCompany.company!.isInitalSetup != true) {
                Navigator.pushNamedAndRemoveUntil(
                    context, "/company_info", (route) => false);
              } else {
                Navigator.pushNamedAndRemoveUntil(
                    context, "/company_home", (route) => false);
              }
            }
          } else {
            isLoading = false;
            notifyListeners();
            CommonWidgets().snackBar(value, context);
          }
        },
      );
    } catch (e) {
      isLoading = false;
      notifyListeners();
      log("error: $e");
    }
  }

  @override
  void dispose() {
    super.dispose();
    companyName.dispose();
    companyEmail.dispose();
    companyPassword.dispose();
    companyConfirmPassword.dispose();
  }
}
