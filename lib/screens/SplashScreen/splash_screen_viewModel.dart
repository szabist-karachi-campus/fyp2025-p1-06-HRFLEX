import 'package:flutter/material.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class SplashScreenViewmodel extends BaseViewModel {
  bool? isOnBoarding;
  bool? isLoggedIn;
  bool? initalSetup;
  bool? employeeLogin;
  bool? hrAdded;
  bool? Company_Info;
  Future<void> onReady(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isOnBoarding = prefs.getBool("isOnBoard") ?? false;
    isLoggedIn = prefs.getBool('Companylogined') ?? false;
    hrAdded = prefs.getBool("hrAdded") ?? false;
    Company_Info = prefs.getBool("company_Info") ?? false;
    initalSetup = prefs.getBool('initalSetup') ?? false;
    employeeLogin = prefs.getBool("employeeLogIn") ?? false;
    final role = prefs.getString("role");

    await Future.delayed(const Duration(seconds: 3), () async {
      LocalizationServices localizationServices = LocalizationServices();
      if (isLoggedIn == true) {
        GlobalizationCompany.company = await localizationServices.getCompany();
        await localizationServices.addCompanyInfotoGlobal();

        GlobalizationCompanyprofile.companyProfile =
            await localizationServices.getCompanyProfile();

        if (initalSetup == true) {
          Navigator.pushNamedAndRemoveUntil(
              context, '/company_home', (route) => false);
        } else {
          Navigator.pushNamedAndRemoveUntil(
              context,
              hrAdded != true
                  ? '/company_inital_setup'
                  : Company_Info != true
                      ? '/company_info'
                      : '/add_location',
              (route) => false);
        }
      } else if (employeeLogin == true) {
        GlobalizationEmployee.employee =
            await localizationServices.getEmployee();
        GlobalizationProfile.Empprofile =
            await localizationServices.getEmpProfile();
        if (role == "hr") {
          Navigator.pushNamedAndRemoveUntil(
              context, '/employee', (route) => false);
        } else if (role == "employee") {
          Navigator.pushNamedAndRemoveUntil(
              context, '/employee_home', (route) => false);
        }
      } else {
        Navigator.of(context).pushReplacementNamed(
            isOnBoarding == false ? "/onboarding" : "/welcome");
      }
    });
  }
}
