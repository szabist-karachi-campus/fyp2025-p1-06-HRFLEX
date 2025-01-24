import 'package:hrflex/models/company_profile.dart';

class GlobalizationCompanyprofile {
  static CompanyProfile? companyProfile;

  static void removeCompanyProfile() {
    companyProfile = null;
  }
}
