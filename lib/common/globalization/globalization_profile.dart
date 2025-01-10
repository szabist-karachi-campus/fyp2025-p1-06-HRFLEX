import 'package:hrflex/models/profile_all.dart';

class GlobalizationProfile {
  static ProfileAll? Empprofile;

  // when logout
  static void removeGlobalizationProfileEmp() {
    Empprofile = null;
  }
}
