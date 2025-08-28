import 'package:hrflex/models/Company.dart';
import 'package:hrflex/models/Shifts.dart';
import 'package:hrflex/models/companyInfo.dart';
import 'package:hrflex/models/location.dart';

class GlobalizationCompany {
  static Company? company;
  static CompanyInfo? companyInfo;
  static List<Shift>? shifts = [];

  static List<Location> locations = [];

  // delete when company logout
  static void globalizationCompanyRemove() {
    company = null;
  }

  // delete company information
  static void globalizationCompanyInfoRemove() {
    companyInfo = null;
  }

  static void globalizationCompanyShifts() {
    shifts = [];
  }

    static void globalizationCompanyLocation() {
    locations = [];
  }
}
