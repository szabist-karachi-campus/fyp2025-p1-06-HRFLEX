import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class EditProfileViewmodel extends BaseViewModel {
  String? startingDate;
  String gender = "male";

  List<String> skills = [
    'CSS',
    'HTML',
    'Developer',
    'Flutter',
    'Figma',
    'GitHub',
    ""
  ];

  Future<void> selectDate(BuildContext context) async {
    DateTime? _picketDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );
    if (_picketDate != null) {
      var format = DateFormat("dd-MM-yyyy");
      startingDate = format.format(_picketDate);
      notifyListeners();
    }
    ;
  }
}
