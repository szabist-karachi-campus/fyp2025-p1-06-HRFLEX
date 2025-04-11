import 'package:flutter/material.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/models/companyInfo.dart';
import 'package:hrflex/repositories/location_permission_service.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class CompanyInfoViewmodel extends BaseViewModel {
  TextEditingController companyText = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String? startingDate;
  String? country;
  String? selectedIndustry;
  List<String> industries = [
    "Technology and IT Services",
    "Healthcare",
    "Education",
    "Retail and E-commerce",
    "Manufacturing",
    "Professional Services",
    "Logistics and Supply Chain",
    "Hospitality",
    "Construction and Real Estate",
    "Media and Entertainment",
    "Nonprofits and NGOs",
    "Energy and Utilities",
    "Telecommunications",
    "Startups"
  ];

  String? companyNameValidator(String? value) {
    if (value == null || value == "") {
      return "Company name is empty";
    } else if (value.length <= 1) {
      return "Company name must be larger then one character";
    } else {
      return null;
    }
  }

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
    LocalizationServices localize = LocalizationServices();
    LocationPermissionService locationPermissionService =
        LocationPermissionService();

    SharedPreferences _prefs = await SharedPreferences.getInstance();

    final isGranded =
        await locationPermissionService.requestLocationPermission(context);

    if (isGranded == true) {
      DateFormat format = DateFormat("dd-MM-yyyy");
      DateTime startDate = format.parse(startingDate!);

      CompanyInfo companyInfo = CompanyInfo(
          companyName: companyText.text,
          industry: selectedIndustry!,
          startingDate: startDate,
          registeredIn: country!);

      _prefs.setBool("Company_info_added", true);

      // Add company information to static global class
      GlobalizationCompany.companyInfo = companyInfo;

      // Add company information to localization class
      localize.addCompanyInitalInfo(companyInfo);

      Navigator.pushNamed(context, '/add_location');
    }
  }

  void industrySelected(BuildContext context, String value) {
    selectedIndustry = value;
    Navigator.of(context).pop();
    notifyListeners();
  }
}
