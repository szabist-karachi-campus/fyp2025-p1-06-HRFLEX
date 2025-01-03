import 'dart:developer';

import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:stacked/stacked.dart';

class ProfileViewmodel extends BaseViewModel {
  ProfileAll? profileAll;

  Future<void> onready() async {
    profileAll = await LocalizationServices().getEmpProfile();
    notifyListeners();
  }
}
