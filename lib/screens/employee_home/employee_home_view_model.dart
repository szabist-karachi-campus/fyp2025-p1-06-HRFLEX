import 'package:flutter/material.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class EmployeeHomeViewModel extends BaseViewModel {
  Future<void> logout(context) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    _prefs.remove('employeeLogIn');
    LocalizationServices().removeEmployee();
    Navigator.of(context).pushNamedAndRemoveUntil(
      '/welcome',
      (route) => false,
    );
  }
}
