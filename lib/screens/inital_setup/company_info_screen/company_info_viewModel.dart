import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/repositories/location_permission_service.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:stacked/stacked.dart';

class CompanyInfoViewmodel extends BaseViewModel {
  TextEditingController companyText = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String? startingDate;
  String? country;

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

  Future<void> continueFun(context) async {
    LocationPermissionService locationPermissionService =
        LocationPermissionService();

    final isGranded =
        await locationPermissionService.requestLocationPermission(context);

    if (isGranded == true) {
      Navigator.pushNamed(context, '/add_location');
    }
  }
}
