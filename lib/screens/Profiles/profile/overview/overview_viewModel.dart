import 'dart:developer';

import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class OverviewViewmodel extends BaseViewModel {
  int skillsLength = 0;
  DateFormat format = DateFormat("DD-MMM-yyyy");
  ProfileAll? profile;

  OverviewViewmodel(String callingPage) {
    // log(GlobalizationProfile.Empprofile!.overview.skills!.length.toString());
    skillsLength = callingPage == "view"
        ? GlobalizationProfile.viewProfile!.overview.skills!.length
        : GlobalizationProfile.Empprofile!.overview.skills!.length;
    profile = callingPage == "view"
        ? GlobalizationProfile.viewProfile
        : GlobalizationProfile.Empprofile;
    notifyListeners();
    log("updated");
  }
}
