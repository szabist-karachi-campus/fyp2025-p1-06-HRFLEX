import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/education.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class EducationPopupViewmodel extends BaseViewModel {
  final formkey = GlobalKey<FormState>();
  String? EduStartingDate;
  String? EduEndDate;
  TextEditingController schoolName = TextEditingController();
  TextEditingController degreeName = TextEditingController();

  Future<void> selectJobStartingDate(BuildContext context) async {
    DateTime? _picketDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );
    if (_picketDate != null) {
      var format = DateFormat("dd-MM-yyyy");
      EduStartingDate = format.format(_picketDate);
      notifyListeners();
    }
    ;
  }

  Future<void> selectJobEndingDate(BuildContext context) async {
    DateTime? _picketDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );
    if (_picketDate != null) {
      var format = DateFormat("dd-MM-yyyy");
      EduEndDate = format.format(_picketDate);
      notifyListeners();
    }
    ;
  }

  String? validateSchoolName(String? schoolName) {
    // Regex pattern for a valid school name (letters, spaces, and apostrophes, hyphens)
    final RegExp schoolNameRegExp = RegExp(r"^[a-zA-Z0-9\s\-\']+$");

    // Check if the school name is empty
    if (schoolName!.isEmpty) {
      return 'School name cannot be empty';
    }

    // Check if the school name matches the regex pattern
    if (!schoolNameRegExp.hasMatch(schoolName)) {
      return 'School name contains invalid characters';
    }

    // Optional: Check if the school name is too short
    if (schoolName.length < 3) {
      return 'School name is too short';
    }

    return null; // Return null if the school name is valid
  }

  String? validateDegreeName(String? degreeName) {
    // Regex pattern for a valid degree name (letters, numbers, and spaces)
    final RegExp degreeNameRegExp = RegExp(r"^[a-zA-Z0-9\s]+$");

    // Check if the degree name is empty
    if (degreeName!.isEmpty) {
      return 'Degree name cannot be empty';
    }

    // Check if the degree name matches the regex pattern
    if (!degreeNameRegExp.hasMatch(degreeName)) {
      return 'Degree name contains invalid characters';
    }

    // Optional: Check if the degree name is too short
    if (degreeName.length < 3) {
      return 'Degree name is too short';
    }

    return null; // Return null if the degree name is valid
  }

  void addEducation(BuildContext context) {
    DateFormat inputFormat = DateFormat("dd-MM-yyyy");

    if (formkey.currentState!.validate()) {
      if (EduStartingDate == null) {
        CommonWidgets().snackBar("Add Start Time", context);
      } else if (EduEndDate == null) {
        CommonWidgets().snackBar("Add End Time", context);
      } else {
        // Parse dates from input strings
        DateTime startDate = inputFormat.parse(EduStartingDate!);
        DateTime endDate = inputFormat.parse(EduEndDate!);

        Education education = Education(
          institute: schoolName.text,
          degreeName: degreeName.text,
          startingDate: startDate,
          endingDate: endDate,
        );

        Navigator.pop(context, education);
      }
    }
  }
}
