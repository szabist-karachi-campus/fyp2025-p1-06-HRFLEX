import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class CompanySigninViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  TextEditingController companyEmail = TextEditingController();
  TextEditingController companyPassword = TextEditingController();

  bool password_visiblity = true;
  bool isLoading = false;

  CompanySigninViewmodel() {
    if (kDebugMode) {
      companyEmail.text = "m.shaheershahid12@gmail.com";
      companyPassword.text = "123456aA";
    }
  }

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

  Future<dynamic> companySignIn(
      String email, String password, BuildContext context) async {
    try {
      isLoading = true;
      notifyListeners();
      SharedPreferences _prefs = await SharedPreferences.getInstance();
      bool hrAdded = _prefs.getBool('hrAdded') ?? false;
      await AuthRepository().companySignIn(email, password).then(
        (value) {
          if (value == true) {
            isLoading = false;
            notifyListeners();
            _prefs.setBool('Companylogined', true);
            if (hrAdded != true) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/company_inital_setup",
                (route) => false,
              );
            } else {
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/company_home",
                (route) => false,
              );
            }
          } else if (value == "wrong credentials") {
            isLoading = false;
            notifyListeners();
            CommonWidgets().snackBar("wrong credentials", context);
          } else if (value == "Email not verified") {
            isLoading = false;
            notifyListeners();
            CommonWidgets().snackBar("email not verified", context);
          } else {
            isLoading = false;
            notifyListeners();
            CommonWidgets().snackBar("email not verified", context);
          }
        },
      );
    } catch (e) {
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
