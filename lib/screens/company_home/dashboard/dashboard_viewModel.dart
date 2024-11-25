import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/repositories/google_auth_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class DashboardViewmodel extends BaseViewModel {
  bool? isLoading;

  Future<void> logoutFun(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    try {
      SharedPreferences _prefs = await SharedPreferences.getInstance();
      _prefs.remove('Companylogined');
      await GoogleAuth(
          googleSignIn: GoogleSignIn(
        clientId:
            "688865258079-e6llsgvadsla48bqv3lt5cuq6ltt1fo5.apps.googleusercontent.com",
      )).logoutGoogle();

      LocalizationServices().removeCompany();
      GlobalizationCompany.globalizationCompanyRemove();
      isLoading = false;
      notifyListeners();
    } catch (e) {
      log("error $e");
      isLoading = false;
      notifyListeners();
    }

    Navigator.of(context).pushNamedAndRemoveUntil(
      '/welcome',
      (route) => false,
    );
  }
}
