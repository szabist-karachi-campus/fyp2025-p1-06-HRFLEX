import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class ExperinceViewmodel extends BaseViewModel {
  int? educationlength;
  int? experiencelength;
  ProfileAll? profile;

  ExperinceViewmodel(String calling) {
    educationlength = calling == "view"
        ? GlobalizationProfile.viewProfile?.experience.education.length ?? 0
        : GlobalizationProfile.Empprofile?.experience.education.length ?? 0;

    experiencelength = calling == "view"
        ? GlobalizationProfile.viewProfile?.experience.workExperience.length ??
            0
        : GlobalizationProfile.Empprofile?.experience.workExperience.length ??
            0;

    profile = calling == "view"
        ? GlobalizationProfile.viewProfile
        : GlobalizationProfile.Empprofile;
    notifyListeners();
  }

  String calculateDuration(String startDateStr, String endDateStr) {
    DateFormat format = DateFormat("yyyy-MM-dd HH:mm:ss.SSS");
    DateTime startDate = format.parse(startDateStr);
    DateTime endDate = format.parse(endDateStr);

    // Calculate the total difference
    int totalMonths = (endDate.year - startDate.year) * 12 +
        (endDate.month - startDate.month);
    int totalDays = endDate.difference(startDate).inDays;

    // Determine what to return
    if (totalMonths >= 12) {
      int years = totalMonths ~/ 12;
      return '$years ${years == 1 ? "year" : "years"}';
    } else if (totalMonths > 0) {
      return '$totalMonths ${totalMonths == 1 ? "month" : "months"}';
    } else {
      return '$totalDays ${totalDays == 1 ? "day" : "days"}';
    }
  }
}
