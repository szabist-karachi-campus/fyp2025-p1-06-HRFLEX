import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class CompanySigninViewmodel extends BaseViewModel {
  TextEditingController companyEmail = TextEditingController();
  TextEditingController companyPassword = TextEditingController();

  bool password_visiblity = false;

  void passwordIsVisible() {
    password_visiblity = !password_visiblity;
    notifyListeners();
  }
}
