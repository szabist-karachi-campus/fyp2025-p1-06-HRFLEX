import 'dart:developer';

import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:stacked/stacked.dart';

class ProfileViewmodel extends BaseViewModel {
  ProfileAll? profile;

  ProfileViewmodel(String? callingPage) {
    log("view Model calling page ${callingPage.toString()}");

    callingPage == "view"
        ? profile = GlobalizationProfile.viewProfile
        : profile = GlobalizationProfile.Empprofile;
    notifyListeners();
  }
}
