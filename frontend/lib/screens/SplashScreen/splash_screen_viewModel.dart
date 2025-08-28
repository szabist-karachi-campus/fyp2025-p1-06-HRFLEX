import 'package:flutter/material.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:hrflex/services/revenueCat_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class SplashScreenViewmodel extends BaseViewModel {
  bool? isOnBoarding;
  bool? isLoggedIn;
  bool? initalSetup;
  bool? employeeLogin;
  bool? hrAdded;
  bool? Company_Info;
  bool? CompanyInfoAdded;
  bool? locationAdded;
  Future<void> onReady(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isOnBoarding = prefs.getBool("isOnBoard") ?? false;
    isLoggedIn = prefs.getBool('Companylogined') ?? false;
    hrAdded = prefs.getBool("hrAdded") ?? false;
    Company_Info = prefs.getBool("company_Info") ?? false;
    initalSetup = prefs.getBool('initalSetup') ?? false;
    employeeLogin = prefs.getBool("employeeLogIn") ?? false;
    final role = prefs.getString("role");
    CompanyInfoAdded = prefs.getBool("Company_info_added");
    locationAdded = prefs.getBool("location_added");

    await Future.delayed(const Duration(seconds: 3), () async {
      LocalizationServices localizationServices = LocalizationServices();
      if (isLoggedIn == true) {
        final isSubscriptionActive = await RevenueCatService.isPremiumUser();

        if (!isSubscriptionActive) {
          GlobalizationCompany.company =
              await localizationServices.getCompany();

          await localizationServices.addCompanyInfotoGlobal();

          GlobalizationCompanyprofile.companyProfile =
              await localizationServices.getCompanyProfile();
              
          Navigator.pushNamedAndRemoveUntil(
              context, "/subscription_screen", (route) => false);
        } else {
          if (initalSetup == true) {
            GlobalizationCompany.company =
                await localizationServices.getCompany();

            await localizationServices.addCompanyInfotoGlobal();

            GlobalizationCompanyprofile.companyProfile =
                await localizationServices.getCompanyProfile();

            Navigator.pushNamedAndRemoveUntil(
                context, '/company_home', (route) => false);
          } else if (CompanyInfoAdded != true) {
            Navigator.pushNamedAndRemoveUntil(
                context, '/company_info', (route) => false);
          } else if (locationAdded != true) {
            GlobalizationCompany.company =
                await localizationServices.getCompany();

            await localizationServices.addCompanyInfotoGlobal();

            Navigator.pushNamedAndRemoveUntil(
                context, '/add_location', (route) => false);
          } else {
            GlobalizationCompany.company =
                await localizationServices.getCompany();
            await localizationServices.addCompanyInfotoGlobal();

            GlobalizationCompanyprofile.companyProfile =
                await localizationServices.getCompanyProfile();

            Navigator.pushNamedAndRemoveUntil(
                context, '/company_inital_setup', (route) => false);
          }
        }
        // else {
        //   Navigator.pushNamedAndRemoveUntil(
        //       context,
        //       CompanyInfoAdded != true
        //           ? '/company_info'
        //           : locationAdded != true
        //               ? '/add_location'
        //               : '/company_inital_setup',
        //       (route) => false);
        // }
      } else if (employeeLogin == true) {
        GlobalizationEmployee.employee =
            await localizationServices.getEmployee();
        GlobalizationProfile.Empprofile =
            await localizationServices.getEmpProfile();
        if (role == "hr" || role == "employee" || role == "admin") {
          Navigator.pushNamedAndRemoveUntil(
              context, '/employee', (route) => false);
        }
      } else {
        Navigator.of(context).pushReplacementNamed(
            isOnBoarding == false ? "/onboarding" : "/welcome");
      }
    });
  }
}
