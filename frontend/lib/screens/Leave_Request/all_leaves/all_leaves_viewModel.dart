import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/repositories/leave_request_repository.dart';
import 'package:stacked/stacked.dart';

class AllLeavesViewmodel extends BaseViewModel {
  bool isLoading = false;
  Future<void> approveOrRejectRequest(
      {required BuildContext context,
      required String leave_id,
      required String leave_status,
      required String hr_id}) async {
    try {
      await LeaveRequestRepository()
          .approveRejectLeave(
              leave_id: leave_id, leave_status: leave_status, hr_id: hr_id)
          .then(
        (value) {
          if (value == true) {
            isLoading == false;
            notifyListeners();
          } else {
            CommonWidgets().snackBar(value, context);
            isLoading == false;
            notifyListeners();
          }
        },
      );
    } catch (e) {}
  }
}
