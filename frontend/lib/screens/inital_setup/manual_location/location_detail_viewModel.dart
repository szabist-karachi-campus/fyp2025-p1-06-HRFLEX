import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/models/Shifts.dart';
import 'package:hrflex/models/coordinate.dart';
import 'package:hrflex/models/location.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class LocationDetailViewmodel extends BaseViewModel {
  TextEditingController address = TextEditingController();
  TextEditingController title = TextEditingController();
  final formKey = GlobalKey<FormState>();
  int? selectedDistance;
  List<int> distance = [10, 20, 30, 50, 100];
  bool isDefault = false;
  Coordinates? coordinates;
  String? googleAddress;

  List<Shift> shifts = [];

  LocationDetailViewmodel(this.coordinates, this.googleAddress) {
    log(coordinates!.toJson().toString());
    log(googleAddress!);

    if (kDebugMode) {
      address.text = "fission tech office, near teen talwar plot not xyz";
      title.text = "Head";
    }
  }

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

  void completeFun(BuildContext context) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();

    final isValidate = formKey.currentState!.validate();

    if (isValidate) {
      if (selectedDistance == null) {
        CommonWidgets().snackBar("Select distance", context);
        return;
      } else if (shifts.isEmpty) {
        CommonWidgets().snackBar("Select shift", context);
        return;
      }
      Location location = Location(
          googleAddress: googleAddress!,
          address: address.text,
          addressTitle: title.text,
          coordinates: coordinates!,
          range: selectedDistance!,
          shifts: shifts,
          isDefault: isDefault);

      GlobalizationCompany.locations.add(location);
      _prefs.setBool("company_Info", true);
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/add_location',
        ModalRoute.withName('/company_info'),
      );

      return;
    }
  }

  void deleteShift(int index) {
    shifts.removeAt(index);
    notifyListeners();
  }
}
