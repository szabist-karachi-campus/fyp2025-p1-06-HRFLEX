import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class AddEmoloyeeViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  TextEditingController employeeName = TextEditingController();
  TextEditingController employeeEmail = TextEditingController();
  String gender = "Male";
  bool? isLoading;

  List<String> genderOptions = ["Male", "Female"];

  String? nameValidator(String? value) {
    if (value == "") {
      return "Please Enter HR Name";
    } else if (value!.length < 3) {
      return "The HR Name is too Small";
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

  Future<void> addEmployee(
      String employeeName, String employeeEmail, BuildContext context) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    try {
      isLoading = true;
      notifyListeners();
      String? companyName = _prefs.getString("compName");
      String? company_id = _prefs.getString("company_id");
      final employee = Empoloyee(
        id: "null",
        employeeName: employeeName,
        email: employeeEmail,
        gender: gender,
        joinedAt: DateTime.now().toString(),
        designation: "Developer",
        department: "Development",
        company: companyName!,
        company_id: company_id!,
        role: "employee",
        assignedLocationId: "",
        assignedLocationName: "",
        assignedShiftId: "",
        assignedShiftName: "",
        coordinates: Coordinates(longitude: 1, latitude: 0),
      );

      await AuthRepository().createEmployee(employee).then(
        (value) {
          if (value == true) {
            isLoading = false;
            notifyListeners();
            Navigator.of(context).pop();
            CommonWidgets().successSnackBar("Employee Added", context);
          } else {
            isLoading = false;
            notifyListeners();
            CommonWidgets().snackBar(value, context);
          }
        },
      );
    } on TimeoutException {
      isLoading = false;
      notifyListeners();
      CommonWidgets().snackBar("Request Timeout", context);
    } catch (e) {
      log(e.toString());
      isLoading = false;
      notifyListeners();
      CommonWidgets().snackBar("Something went wrong", context);
    }
  }
}
