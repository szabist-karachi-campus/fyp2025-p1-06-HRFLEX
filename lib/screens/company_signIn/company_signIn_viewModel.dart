import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:hrflex/repositories/google_auth_repository.dart';
import 'package:hrflex/services/revenueCat_service.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CompanySigninViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  TextEditingController companyEmail = TextEditingController();
  TextEditingController companyPassword = TextEditingController();

  bool password_visiblity = true;
  bool isLoading = false;

  void passwordIsVisible() {
    password_visiblity = !password_visiblity;
    notifyListeners();
  }

  String? validateEmail(String? email) {
    if (email!.isEmpty) {
      return 'Please enter your email';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Please enter your password';
    }
    return null;
  }

// Company Sign In function

  Future<dynamic> companySignIn(
      String email, String password, BuildContext context) async {
    try {
      isLoading = true;
      notifyListeners();
      SharedPreferences _prefs = await SharedPreferences.getInstance();
      await AuthRepository().companySignIn(email, password).then(
        (value) async {
          if (value == true) {
            isLoading = false;
            notifyListeners();
            _prefs.setBool('Companylogined', true);

            final isUserSubscribed = await RevenueCatService.isPremiumUser();

            if (isUserSubscribed) {
              if (GlobalizationCompany.company!.isInitalSetup != true) {
                _prefs.setBool("initalSetup", false);
                Navigator.pushNamedAndRemoveUntil(
                  // ignore: use_build_context_synchronously
                  context,
                  "/company_inital_setup",
                  (route) => false,
                );
              } else {
                _prefs.setBool("initalSetup", true);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/company_home",
                  (route) => false,
                );
              }
            } else {
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/subscription_screen",
                (route) => false,
              );
            }
          } else {
            isLoading = false;
            notifyListeners();
            CommonWidgets().snackBar(value, context);
          }
        },
      );
    } on TimeoutException {
      isLoading = false;
      notifyListeners();
      CommonWidgets().snackBar("Request Timeout", context);
    } catch (e) {
      isLoading = false;
      notifyListeners();
      log(e.toString());
    }
  }

  Future<void> googleSignIn(BuildContext context) async {
    try {
      isLoading = true;
      notifyListeners();
      SharedPreferences _prefs = await SharedPreferences.getInstance();
      await GoogleAuth(
        googleSignIn: GoogleSignIn(
          clientId:
              "688865258079-e6llsgvadsla48bqv3lt5cuq6ltt1fo5.apps.googleusercontent.com",
        ),
      ).signInwithGoogle().then(
        (value) async {
          if (value == true) {
            isLoading = false;
            notifyListeners();
            _prefs.setBool('Companylogined', true);

            final isUserSubscribed = await RevenueCatService.isPremiumUser();
            if (isUserSubscribed) {
              if (GlobalizationCompany.company!.isInitalSetup != true) {
                _prefs.setBool("initalSetup", false);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/company_inital_setup",
                  (route) => false,
                );
              } else {
                _prefs.setBool("initalSetup", true);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/company_home",
                  (route) => false,
                );
              }
            } else {
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/subscription_screen",
                (route) => false,
              );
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
      log(e.toString());
    }
  }

  @override
  void dispose() {
    super.dispose();
    companyEmail.dispose();
    companyPassword.dispose();
  }
}
