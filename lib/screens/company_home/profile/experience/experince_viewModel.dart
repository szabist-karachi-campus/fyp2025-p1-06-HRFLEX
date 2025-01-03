import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/services/localization_services.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class ExperinceViewmodel extends BaseViewModel {
  ProfileAll? profileAll;
  int educationlength = 0;
  int experiencelength = 0;

  ExperinceViewmodel(ProfileAll profile) {
    this.profileAll = profile;

    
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
