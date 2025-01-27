import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class NewRecruitmentViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  bool isLoading = false;
  String gender = "male";
  String? joiningDate;
  String? joindate;

  TextEditingController employeeName = TextEditingController();
  TextEditingController employeeEmail = TextEditingController();
  TextEditingController employeeDesignation = TextEditingController();

  List<String> departments = [
    "Accounting",
    "Administration",
    "Advertising",
    "Audit",
    "Business Development",
    "Compliance",
    "Content Creation",
    "Corporate Strategy",
    "Customer Support",
    "Data Analytics",
    "Design",
    "Engineering",
    "Facilities Management",
    "Finance",
    "Health and Safety",
    "Human Resources",
    "Information Technology",
    "Legal",
    "Logistics",
    "Maintenance",
    "Marketing",
    "Operations",
    "Payroll",
    "Procurement",
    "Product Management",
    "Public Relations",
    "Quality Assurance",
    "Research and Development",
    "Risk Management",
    "Sales",
    "Security",
    "Social Media Management",
    "Supply Chain",
    "Sustainability",
    "Talent Acquisition",
    "Taxation",
    "Technical Support",
    "Training and Development",
    "Transportation",
    "User Experience (UX)",
    "Warehouse Management",
    "Web Development"
  ];

  String selectedDepartment = "Select Department";

  Future<void> selectDate(BuildContext context) async {
    DateTime? _picketDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );

    if (_picketDate != null) {
      var format = DateFormat("dd-MM-yyyy");
      joindate = _picketDate.toString();
      joiningDate = format.format(_picketDate);
      notifyListeners();
    }
  }

  Future<void> completeEmployeeAdd(
      BuildContext context,
      String empName,
      String empEmail,
      String empGender,
      String empJoiningDate,
      String empDesignation,
      String empDepartment) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    CommonWidgets commonWidgets = CommonWidgets();
    if (formKey.currentState!.validate()) {
      if (joiningDate == "" || joiningDate == null) {
        commonWidgets.snackBar("Enter Joining Date", context);
      } else if (selectedDepartment == "Select Department") {
        commonWidgets.snackBar("Enter Designation", context);
      } else {
        // backend api
        try {
          isLoading = true;
          notifyListeners();
          String? companyName = _prefs.getString("compName");
          String? company_id = _prefs.getString("company_id");
          final employee = Empoloyee(
            id: "null",
            employeeName: empName,
            email: empEmail,
            gender: gender,
            joinedAt: joindate!,
            designation: empDesignation,
            department: empDepartment,
            company: companyName!,
            company_id: company_id!,
            role: "employee",
          );

          await AuthRepository().createEmployee(employee).then(
            (value) {
              if (value == true) {
                isLoading = false;
                notifyListeners();
                Navigator.pop(context);
                commonWidgets.successSnackBar(
                    "Employee Addedd Successfully", context);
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
  }

  // Validate Employee Name
  String? validateName(String? name) {
    if (name == null || name.trim().isEmpty) {
      return "Name cannot be empty";
    } else if (!RegExp(r"^[a-zA-Z\s]+$").hasMatch(name)) {
      return "Name can only contain letters and spaces";
    } else if (name.trim().length < 3) {
      return "Name must be at least 3 characters long";
    }
    return null;
  }

  // Validate Employee Email
  String? validateEmail(String? email) {
    if (email == null || email.trim().isEmpty) {
      return "Email cannot be empty";
    } else if (!RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$")
        .hasMatch(email)) {
      return "Enter a valid email address";
    }
    return null;
  }

  // Validate Employee Designation
  String? validateDesignation(String? designation) {
    if (designation == null || designation.trim().isEmpty) {
      return "Designation cannot be empty";
    } else if (!RegExp(r"^[a-zA-Z\s]+$").hasMatch(designation)) {
      return "Designation can only contain letters and spaces";
    } else if (designation.trim().length < 2) {
      return "Designation must be at least 2 characters long";
    }
    return null;
  }
}
