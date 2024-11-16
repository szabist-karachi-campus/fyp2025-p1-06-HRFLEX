import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class CompanySigninViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  TextEditingController companyEmail = TextEditingController();
  TextEditingController companyPassword = TextEditingController();

  bool password_visiblity = true;

  void passwordIsVisible() {
    password_visiblity = !password_visiblity;
    notifyListeners();
  }

  String? validateEmail(String? email) {
    if (email!.isEmpty) {
      return 'Please enter your email';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Please enter your password';
    }
    return null;
  }

  @override
  void dispose() {
    super.dispose();
    companyEmail.dispose();
    companyPassword.dispose();
  }
}
