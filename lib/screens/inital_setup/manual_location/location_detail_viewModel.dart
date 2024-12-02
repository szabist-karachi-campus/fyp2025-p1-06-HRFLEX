import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/Shift.dart';
import 'package:stacked/stacked.dart';

class LocationDetailViewmodel extends BaseViewModel {
  
  TextEditingController address = TextEditingController();
  TextEditingController title = TextEditingController();
  final formKey = GlobalKey<FormState>();
  int? selectedDistance;
  List<int> distance = [10, 20, 30, 50, 100];
  List<Shift> shifts = [];
  bool isDefault = false;

  String? validateCompleteAddress(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your complete address.';
    }
    if (value.length < 10) {
      return 'Address must be at least 10 characters long.';
    }
    if (!RegExp(r'^[a-zA-Z0-9\s,.-]+$').hasMatch(value)) {
      return 'Address contains invalid characters.';
    }
    return null; // Return null if the input is valid
  }

  String? validateAddressTitle(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an address title.';
    }
    if (value.length < 3) {
      return 'Title must be at least 3 characters long.';
    }
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
      return 'Title can only contain letters and spaces.';
    }
    return null; // Return null if the input is valid
  }

  void completeFun(BuildContext context) {
    final isValidate = formKey.currentState!.validate();

    if (selectedDistance == null) {
      CommonWidgets().snackBar("Select distance", context);
      return;
    }

    if (shifts.isEmpty) {
      CommonWidgets().snackBar("Select shift", context);
      return;
    }

    if (isValidate) {
      log("complete");
      log(isDefault.toString());
      return;
    }
  }

  void deleteShift(int index) {
    shifts.removeAt(index);
    notifyListeners();
  }
}
