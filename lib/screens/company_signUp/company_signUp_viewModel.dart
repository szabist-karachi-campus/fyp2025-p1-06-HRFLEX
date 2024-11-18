import 'dart:math';
import 'package:flutter/foundation.dart';

import 'package:flutter/cupertino.dart';
import 'package:hrflex/models/Company.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:stacked/stacked.dart';

class CompanySignupViewmodel extends BaseViewModel {
  TextEditingController companyName = TextEditingController();
  TextEditingController companyEmail = TextEditingController();
  TextEditingController companyPassword = TextEditingController();
  TextEditingController companyConfirmPassword = TextEditingController();
  final formKey = GlobalKey<FormState>();

  CompanySignupViewmodel() {
    if (kDebugMode) {
      companyName.text = "Shaheer";
      companyEmail.text = "m.shaheershahid12@gmail.com";
      companyConfirmPassword.text = "123456aA";
      companyPassword.text = "123456aA";
    }
  }

  bool password_visiblity = true;
  bool Confirm_password_visiblity = true;
  bool isLoading = false;

  void passwordIsVisible() {
    password_visiblity = !password_visiblity;
    notifyListeners();
  }

  void confirmPasswordIsVisible() {
    Confirm_password_visiblity = !Confirm_password_visiblity;
    notifyListeners();
  }

  Future<bool> SignUp() async {
    try {
      isLoading = true;
      notifyListeners();
      Company company = Company(
          Companyname: companyName.text,
          email: companyEmail.text,
          password: companyPassword.text);

      final success = await AuthRepository().companySignUp(company);

      if (success) {
        isLoading = false;
        notifyListeners();
        return true;
      }
      isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      print(e);
      return false;
    }
  }

  String? nameValidator(String? value) {
    if (value == "") {
      return "Please Enter Company Name";
    } else if (value!.length < 3) {
      return "The Company Name is too Small";
    } else {
      return null;
    }
  }

  String? emailValidator(String? value) {
    if (value!.isEmpty) {
      return "Email is required.";
    }

    // Check for the "@" symbol
    if (!value.contains('@')) {
      return "Email must contain an '@' symbol.";
    }

    final parts = value.split('@');
    if (parts.length != 2) {
      return "Email must contain only one '@' symbol.";
    }

    final username = parts[0];
    final domain = parts[1];

    // Check username part
    if (username.isEmpty) {
      return "Email must have characters before '@'.";
    }
    if (!RegExp(r'^[a-zA-Z0-9._-]+$').hasMatch(username)) {
      return "Username part of email can only contain letters, digits, dots (.), underscores (_), and hyphens (-).";
    }

    // Check domain part
    if (domain.isEmpty) {
      return "Email must have a domain after '@'.";
    }

    final domainParts = domain.split('.');

    // Domain name check
    if (domainParts.length < 2) {
      return "Email domain must contain a '.' (e.g., example.com).";
    }

    final domainName = domainParts.sublist(0, domainParts.length - 1).join(".");
    final topLevelDomain = domainParts.last;

    if (!RegExp(r'^[a-zA-Z0-9.-]+$').hasMatch(domainName)) {
      return "Domain name can only contain letters, digits, dots (.), and hyphens (-).";
    }

    // Top-level domain check
    if (topLevelDomain.length < 2 ||
        !RegExp(r'^[a-zA-Z]+$').hasMatch(topLevelDomain)) {
      return "Top-level domain must be at least 2 characters and only contain letters.";
    }

    // If all checks pass
    return null;
  }

  String? validatePassword(String? value) {
    if (value!.isEmpty) {
      return "Password is required.";
    }

    // Check for minimum length of 8 characters
    if (value.length < 8) {
      return "Password must be at least 8 characters long.";
    }

    // Check for at least one uppercase letter
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return "Password must contain at least one uppercase letter.";
    }

    // Check for at least one lowercase letter
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return "Password must contain at least one lowercase letter.";
    }

    // If all checks pass
    return null;
  }

  String? validateconfirmPassword(String? value) {
    if (value!.isEmpty) {
      return "Please confirm your password.";
    }

    if (companyPassword.text != value) {
      return "Passwords do not match.";
    }

    return null;
  }

  @override
  void dispose() {
    super.dispose();
    companyName.dispose();
    companyEmail.dispose();
    companyPassword.dispose();
    companyConfirmPassword.dispose();
  }
}
