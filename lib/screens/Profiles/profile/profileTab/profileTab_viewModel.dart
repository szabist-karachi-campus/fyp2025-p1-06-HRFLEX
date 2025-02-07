import 'dart:developer';

import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class ProfiletabViewmodel extends BaseViewModel {
  String? joinedAt;
  ProfileAll? profile;

  ProfiletabViewmodel(String callingPage) {
    String? joingDate = callingPage == "view"
        ? GlobalizationProfile.viewProfile!.profile.joining_date
        : GlobalizationProfile.Empprofile!.profile.joining_date;

    DateFormat format = DateFormat("DD-MMM-yyyy");
    joinedAt = format.format(DateTime.parse(joingDate!));
    log(joinedAt.toString());

    profile = callingPage == "view"
        ? GlobalizationProfile.viewProfile
        : GlobalizationProfile.Empprofile;
    notifyListeners();
  }
}
