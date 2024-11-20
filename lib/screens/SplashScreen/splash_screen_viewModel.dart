import 'package:flutter/material.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class SplashScreenViewmodel extends BaseViewModel {
  bool? isOnBoarding;
  bool? isLoggedIn;
  bool? hrAdded;
  bool? employeeLogin;

  Future<void> onReady(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isOnBoarding = prefs.getBool("isOnBoard") ?? false;
    isLoggedIn = prefs.getBool('Companylogined') ?? false;
    hrAdded = prefs.getBool('hrAdded') ?? false;
    employeeLogin = prefs.getBool("employeeLogIn") ?? false;
    final role = prefs.getString("role");

    await Future.delayed(const Duration(seconds: 3), () async {
      if (isLoggedIn == true) {
        GlobalizationCompany.company =
            await LocalizationServices().getCompany();
        if (hrAdded == true) {
          Navigator.pushNamedAndRemoveUntil(
              context, '/company_home', (route) => false);
        } else {
          Navigator.pushNamedAndRemoveUntil(
              context, '/company_inital_setup', (route) => false);
        }
      } else if (employeeLogin == true) {
        GlobalizationEmployee.employee =
            await LocalizationServices().getEmployee();
        if (role == "hr") {
          Navigator.pushNamedAndRemoveUntil(
              context, '/hr_home', (route) => false);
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
