import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class ExperiencePopupViewmodel extends BaseViewModel {
  String? jobStartingDate;
  String? jobEndDate;
  String selectedJobType = "Full-Time";

  List<String> jobType = [
    'Full-time',
    'Part-time',
    'Self-employed',
    'Freelance',
    'Contrace',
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
}
