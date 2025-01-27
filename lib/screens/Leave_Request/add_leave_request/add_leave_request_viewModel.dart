import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/repositories/leave_request_repository.dart';
import 'package:stacked/stacked.dart';

class AddLeaveRequestViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailContent = TextEditingController();

  bool isLoading = false;

  // Corrected validator function
  String? validateEmailBody(String? emailBody) {
    if (emailBody == null || emailBody.trim().isEmpty) {
      return 'Email body cannot be empty.';
    }
    if (emailBody.length > 5000) {
      return 'Email body exceeds the maximum allowed length of 5000 characters.';
    }
    final prohibitedPatterns =
        RegExp(r'<script[\s\S]*?>[\s\S]*?</script>', caseSensitive: false);
    if (prohibitedPatterns.hasMatch(emailBody)) {
      return 'Email body contains prohibited content.';
    }
    return null; // Return null if valid
  }

  void sentRequest(BuildContext context, String emailContent) {
    CommonWidgets commonWidgets = CommonWidgets();
    if (formKey.currentState!.validate()) {
      log(emailContent);
      log(DateTime.now().toString());
      log(GlobalizationEmployee.employee!.id);
    }

    try {
      isLoading = true;
      notifyListeners();
      LeaveRequestRepository()
          .sentLeaveRequest(GlobalizationEmployee.employee!.id, emailContent,
              DateTime.now().toString())
          .then(
        (value) {
          if (value == true) {
            commonWidgets.successSnackBar("Email Sent to the HR", context);
            Navigator.pop(context, "re-fresh");
            isLoading = false;
            notifyListeners();
          } else {
            commonWidgets.snackBar(value, context);
            isLoading = false;
            notifyListeners();
          }
        },
      );
    } catch (e) {
      commonWidgets.successSnackBar("Server Error", context);
      isLoading = false;
      notifyListeners();
    }
  }
}
