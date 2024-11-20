import 'package:hrflex/models/Company.dart';

class GlobalizationCompany {
  static Company? company;

  // delete when user logout
  static void globalizationCompanyRemove() {
    company = null;
  }
}
