import 'dart:developer';

import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/leave_request.dart';
import 'package:hrflex/repositories/leave_request_repository.dart';
import 'package:stacked/stacked.dart';

class AllRequestLeaveViewmodel extends BaseViewModel {
  late List<LeaveRequest> leaveRequests = [];
  bool isloading = false;

  Future<void> onready() async {
    try {
      isloading = true;
      notifyListeners();
      await LeaveRequestRepository()
          .getEmployeeleavesRequests(GlobalizationEmployee.employee!.company_id,
              GlobalizationEmployee.employee?.id ?? "")
          .then(
        (value) {
          if (value.isNotEmpty) {
            leaveRequests = value;
            log(leaveRequests[1].id.toString());
            isloading = false;
            notifyListeners();
          } else {
            leaveRequests = [];
            isloading = false;
            notifyListeners();
          }
        },
      );
    } catch (e) {}
  }
}
