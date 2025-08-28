import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/models/Company.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/models/companyInfo.dart';
import 'package:hrflex/models/location.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:hrflex/repositories/attendance_repository.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

enum Gender { male, female }

class CompanyInitalSetupViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  TextEditingController hrName = TextEditingController();
  TextEditingController hrEmail = TextEditingController();
  String? joiningDate;
  List<Location> allLocations = [];

  String gender = "male";
  String designation = "HR Executive";
  String? selectedLocation;
  String? selectedShift;
  bool? isLoading;

  CompanyInitalSetupViewmodel() {
    if (kDebugMode) {
      hrEmail.text = "m.shaheershahid12@gmail.com";
      hrName.text = "Shaheer";
    }
  }

  List<String> genderOptions = ["Male", "Female"];

  List<String> hrdesignation = [
    "HR Executive",
    "HR Manager",
    "HR Director",
    "Chief Human Resources Officer (CHRO)",
    "HR Assistant",
    "Hr Recruiter"
  ];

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

  void DebugModNav(BuildContext context) {
    Navigator.of(context)
        .pushNamedAndRemoveUntil("/company_info", (route) => false);
  }

  Future<void> createHR(
      String hrName, String hrEmail, BuildContext context) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    try {
      // onReady(context);
      // log(GlobalizationCompany.locations.toString());
      isLoading = true;
      notifyListeners();
      String? companyName = _prefs.getString("compName");
      String? company_id = _prefs.getString("company_id");

      Location currLocation = allLocations.firstWhere(
        (loc) => loc.addressTitle == selectedLocation,
      );

      CompanyInfo companyInfo =
          await LocalizationServices().getCompanyInitialInformation();

      final hr = Empoloyee(
          employeeName: hrName,
          email: hrEmail,
          gender: gender,
          joinedAt: DateTime.now().toString(),
          designation: designation,
          department: "HR",
          company: companyInfo.companyName,
          company_id: company_id!,
          role: "hr",
          assignedLocationId: currLocation.id ?? "",
          assignedLocationName: selectedLocation!,
          assignedShiftId: currLocation.shifts
              .firstWhere(
                (shift) => shift.shiftTitle == selectedShift,
              )
              .id!,
          assignedShiftName: selectedShift!,
          coordinates: Coordinates(
              latitude: currLocation.coordinates.latitude,
              longitude: currLocation.coordinates.longitude));

      await AuthRepository().createEmployee(hr).then(
        (value) {
          if (value == true) {
            isLoading = false;
            notifyListeners();

            _prefs.setBool('initalSetup', true);
            _prefs.setBool('hrAdded', true);

            Navigator.of(context)
                .pushNamedAndRemoveUntil("/company_home", (route) => false);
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

  Future<void> selectDate(BuildContext context) async {
    DateTime? _picketDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );

    if (_picketDate != null) {
      var format = DateFormat("dd-MM-yyyy");
      joiningDate = format.format(_picketDate);
      notifyListeners();
    }
  }

  Future<void> onReady(BuildContext context) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    try {
      String? company_id = _prefs.getString("company_id");

      await AttendanceRepository().getlocations(company_id ?? "").then((value) {
        if (value[1] == true) {
          allLocations.clear(); // Clear old data before adding new data
          allLocations.addAll(value[0]); // Add new data
          notifyListeners(); // Notify UI after updating the list
        } else {
          CommonWidgets().snackBar("Something went wrong", context);
        }
      });
    } catch (e) {
      log(e.toString());
    }
  }

  void validateAndSubmit(BuildContext context) {
    CommonWidgets commonWidgets = CommonWidgets();
    if (joiningDate == "" || joiningDate == null) {
      return commonWidgets.snackBar("Enter Joining Date", context);
    } else if (selectedLocation == "" || selectedLocation == null) {
      return commonWidgets.snackBar(
          "Enter Employee's Office Location", context);
    } else if (selectedShift == "" || selectedShift == null) {
      return commonWidgets.snackBar("Enter Employee's Office Shift", context);
    } else {
      createHR(hrName.text, hrEmail.text, context);
    }
  }
}
