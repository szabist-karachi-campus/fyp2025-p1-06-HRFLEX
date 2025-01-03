import 'dart:developer';

import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class ProfiletabViewmodel extends BaseViewModel {
  ProfileAll? profileAll;
  String? joinedAt;

  ProfiletabViewmodel(ProfileAll pprofile) {
    this.profileAll = pprofile;

    String? joingDate = profileAll!.profile.joining_date;

    DateFormat format = DateFormat("DD-MMM-yyyy");
    joinedAt = format.format(DateTime.parse(joingDate!));
    log(joinedAt.toString());
  }
}
