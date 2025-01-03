import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:stacked/stacked.dart';

class OverviewViewmodel extends BaseViewModel {
  ProfileAll? profileAll;
  int skillsLength = 0;

  OverviewViewmodel(ProfileAll profile) {
    this.profileAll = profile;

    skillsLength = profile.overview.skills.length;
  }
}
