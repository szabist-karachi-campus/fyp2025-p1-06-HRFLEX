import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class EducationPopupViewmodel extends BaseViewModel {
  String? EduStartingDate;
  String? EduEndDate;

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
}
