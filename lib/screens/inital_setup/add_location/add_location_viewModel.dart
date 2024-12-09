import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/Company_Intial_data.dart';
import 'package:hrflex/repositories/company_data_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:stacked/stacked.dart';

class AddLocationViewmodel extends BaseViewModel {
  bool isLoading = false;

  void completeFun(BuildContext context, CompanyInitalData companyInitalData) {
    isLoading = true;
    notifyListeners();

    try {
      CompanyDataRepository().addCompanyInitalData(companyInitalData).then(
        (value) {
          if (value == true) {
            LocalizationServices localizationServices = LocalizationServices();
            isLoading = false;
            notifyListeners();
            localizationServices.removeCompanyInitalInfo();
            Navigator.of(context)
                .pushNamedAndRemoveUntil("/company_home", (route) => false);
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
