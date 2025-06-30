import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:hrflex/repositories/google_auth_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:hrflex/services/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class AllEmployeeViewmodel extends BaseViewModel {
  bool isLoading = false;
  //   late Future<List<ProfileAll>> profiles;

  // void onready() {
  //   profiles = ProfileRepository()
  //       .getEmployeeProfiles(GlobalizationEmployee.employee!.company_id);
  // }

  Future<void> CompanylogoutFun(BuildContext context) async {
    LocalizationServices localizationServices = LocalizationServices();
    isLoading = true;
    notifyListeners();
    try {
      SharedPreferences _prefs = await SharedPreferences.getInstance();
      OneSignalNotificationServices().OneSignalLogout();
      _prefs.remove('Companylogined');
      await GoogleAuth(
          googleSignIn: GoogleSignIn(
        clientId:
            "688865258079-e6llsgvadsla48bqv3lt5cuq6ltt1fo5.apps.googleusercontent.com",
      )).logoutGoogle();

      await AuthRepository()
          .removeCompanyPlayerId(GlobalizationCompany.company?.id ?? "");

      localizationServices.removeCompany();
      localizationServices.removeCompanyInitalInfo();
      localizationServices.removeCompanyProfile();

      GlobalizationCompany.globalizationCompanyRemove();
      GlobalizationCompany.globalizationCompanyInfoRemove();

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
