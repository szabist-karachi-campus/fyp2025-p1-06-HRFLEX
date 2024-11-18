import 'package:flutter/material.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class DashboardViewmodel extends BaseViewModel {
  bool? isLoading;

  Future<void> logoutFun(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    _prefs.remove('Companylogined');
    LocalizationServices().removeCompany();

    isLoading = false;
    notifyListeners();
    Navigator.of(context).pushNamedAndRemoveUntil(
      '/welcome',
      (route) => false,
    );
  }
}
