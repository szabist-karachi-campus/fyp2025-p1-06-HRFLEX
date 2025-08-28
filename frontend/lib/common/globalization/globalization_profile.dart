import 'package:hrflex/models/profile_all.dart';

class GlobalizationProfile {
  static ProfileAll? Empprofile;

  static ProfileAll? viewProfile;

  // when logout
  static void removeGlobalizationProfileEmp() {
    Empprofile = null;
  }
  
  static void removeViewProfile() {
    viewProfile = null;
  }
}
