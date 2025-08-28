import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/work_experience.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class ExperiencePopupViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  String? jobStartingDate;
  String? jobEndDate;
  String selectedJobType = "Full-Time";
  TextEditingController jobTitle = TextEditingController();
  TextEditingController companyName = TextEditingController();
  TextEditingController location = TextEditingController();

  List<String> jobType = [
    'Full-time',
    'Part-time',
    'Self-employed',
    'Freelance',
    'Contract',
    'Internship',
    'Apprenticeship',
    'Seasonal'
  ];

  Future<void> selectJobStartingDate(BuildContext context) async {
    DateTime? _picketDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );
    if (_picketDate != null) {
      var format = DateFormat("dd-MM-yyyy");
      jobStartingDate = format.format(_picketDate);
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
      jobEndDate = format.format(_picketDate);
      notifyListeners();
    }
    ;
  }

  String? validateJobTitle(String? jobTitle) {
    // Regex pattern for a valid job title
    final RegExp jobTitleRegExp = RegExp(r"^[a-zA-Z0-9\s\-']+$");

    // Check if the job title is empty
    if (jobTitle!.isEmpty) {
      return 'Job title cannot be empty';
    }

    // Check if the job title matches the regex pattern
    if (!jobTitleRegExp.hasMatch(jobTitle)) {
      return 'Job title contains invalid characters';
    }

    // Optional: Check if the job title is too short
    if (jobTitle.length < 3) {
      return 'Job title is too short';
    }

    return null; // Return null if the job title is valid
  }

  String? validateCompanyName(String? companyName) {
    // Regex pattern for a valid company name
    final RegExp companyNameRegExp = RegExp(r"^[a-zA-Z0-9\s&\-']+$");

    // Check if the company name is empty
    if (companyName!.isEmpty) {
      return 'Company name cannot be empty';
    }

    // Check if the company name matches the regex pattern
    if (!companyNameRegExp.hasMatch(companyName)) {
      return 'Company name contains invalid characters';
    }

    // Optional: Check if the company name is too short
    if (companyName.length < 3) {
      return 'Company name is too short';
    }

    return null; // Return null if the company name is valid
  }

  String? validateLocation(String? location) {
    // Regex pattern for a valid location
    final RegExp locationRegExp = RegExp(r"^[a-zA-Z0-9\s,.\-']+$");

    // Check if the location is empty
    if (location!.isEmpty) {
      return 'Location cannot be empty';
    }

    // Check if the location matches the regex pattern
    if (!locationRegExp.hasMatch(location)) {
      return 'Location contains invalid characters';
    }

    // Optional: Check if the location is too short
    if (location.length < 3) {
      return 'Location is too short';
    }

    return null; // Return null if the location is valid
  }

  void AddExperience(BuildContext context) {
    DateFormat format = DateFormat("dd-MM-yyyy"); // Define the format

    if (formKey.currentState!.validate()) {
      if (jobStartingDate == null) {
        CommonWidgets().snackBar("Add Starting Date", context);
      } else if (jobEndDate == null) {
        CommonWidgets().snackBar("Add Ending Date", context);
      } else {
        WorkExperience workExperience = WorkExperience(
            title: jobTitle.text,
            company: companyName.text,
            jobType: selectedJobType,
            startingDate: format.parse(jobStartingDate!),
            endingDate: format.parse(jobEndDate!),
            jobLocation: location.text);
        log(workExperience.company);
        log(workExperience.title);
        log(workExperience.jobType);
        log(workExperience.startingDate.toString());
        log(workExperience.toString());
        Navigator.pop(context, workExperience);
      }
    }
  }
}
