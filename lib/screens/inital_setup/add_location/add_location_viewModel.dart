import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/models/Company_Intial_data.dart';
import 'package:hrflex/models/company_profile.dart';
import 'package:hrflex/repositories/company_data_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class AddLocationViewmodel extends BaseViewModel {
  bool isLoading = false;

  Future<void> completeFun(
      BuildContext context,
      CompanyInitalData companyInitalData,
      CompanyProfile companyProfile) async {
    isLoading = true;
    notifyListeners();
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    try {
      CompanyDataRepository().addCompanyInitalData(companyInitalData).then(
        (value) {
          if (value == true) {
            CompanyDataRepository().companyProfile(companyProfile).then(
              (value) async {
                if (value == true) {
                  LocalizationServices localizationServices =
                      LocalizationServices();
                  localizationServices.addCompanyProfile(companyProfile);
                  GlobalizationCompanyprofile.companyProfile = companyProfile;
                  
                  _prefs.setBool('location_added', true);

                  isLoading = false;
                  notifyListeners();

                  Navigator.of(context).pushNamedAndRemoveUntil(
                      "/company_inital_setup", (route) => false);
                }
              },
            );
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
}
