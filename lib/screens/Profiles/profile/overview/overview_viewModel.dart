import 'dart:developer';

import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class OverviewViewmodel extends BaseViewModel {
  int skillsLength = 0;
  DateFormat format = DateFormat("DD-MMM-yyyy");

  OverviewViewmodel() {
    // this.profileAll = profile;
    // notifyListeners();
    skillsLength = GlobalizationProfile.Empprofile!.overview!.skills!.length;
  }

  Future<void> onready() async {
    // log("checking for onready that its running from navigator.pop");
    // profileAll = await LocalizationServices().getEmpProfile();
    // notifyListeners();
    log("updated");
    notifyListeners();
  }
}
