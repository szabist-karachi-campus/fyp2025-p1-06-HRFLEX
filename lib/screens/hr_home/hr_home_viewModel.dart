import 'package:flutter/cupertino.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class HrHomeViewmodel extends BaseViewModel {
  String? employeeName;
  String? employeeEmail;
  Future<void> onready() async {
    await getuserData();
  }

  Future<void> getuserData() async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    employeeName = _prefs.getString('employeeName');
    employeeEmail = _prefs.getString('employeeEmail');
    notifyListeners();
  }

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
