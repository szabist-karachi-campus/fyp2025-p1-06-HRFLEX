import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/leave_request.dart';
import 'package:hrflex/repositories/leave_request_repository.dart';
import 'package:hrflex/screens/Leave_Request/all_leave_request/all_leave_request_widget.dart';
import 'package:hrflex/screens/Leave_Request/all_leaves/all_leaves_viewModel.dart';
import 'package:hrflex/screens/Leave_Request/all_leaves/all_leaves_widget.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class AllLeavesView extends StatelessWidget {
  const AllLeavesView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => AllLeavesViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
              preferredSize: Size(width, appBarHeight),
              child:
                  CommonWidgets().appBar(context, "All Leave Requests", true)),
          body: Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: Column(
              children: [
                Flexible(
                    child: FutureBuilder<List<LeaveRequest>>(
                  future: LeaveRequestRepository().getAllLeavesRequests(
                      GlobalizationEmployee.employee!.company_id,
                      GlobalizationEmployee.employee!.id),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                          child: CircularProgressIndicator(
                        backgroundColor: Colors.black,
                        strokeWidth: 2,
                      )); // Show loading spinner
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(
                        child: CommonWidgets().italicText(
                            text: "No Leave Requests",
                            fontSize: 16,
                            fontweight: FontWeight.w500,
                            color: Colors.black),
                      );
                    } else {
                      List<LeaveRequest> leaveRequests = snapshot.data!;
                      return ListView.builder(
                        itemCount: leaveRequests.length,
                        itemBuilder: (context, index) {
                          return AllLeavesWidget().LeaveWidget(
                            context,
                            width,
                            height,
                            DateFormat("DD-MMM-yyyy").format(DateTime.parse(
                                leaveRequests[index].requestSentAt)),
                            leaveRequests[index].senderEmployeeEmail,
                            leaveRequests[index].leaveStatus,
                            () {
                              viewModel.approveOrRejectRequest(
                                  context: context,
                                  leave_id: leaveRequests[index].id!,
                                  leave_status: "approved",
                                  hr_id: leaveRequests[index].receiverHrId);
                              Navigator.pop(context);
                            },
                            () {
                              viewModel.approveOrRejectRequest(
                                  context: context,
                                  leave_id: leaveRequests[index].id!,
                                  leave_status: "rejected",
                                  hr_id: leaveRequests[index].receiverHrId);
                              Navigator.pop(context);
                            },
                          );
                        },
                      );
                    }
                  },
                )),
              ],
            ),
          ),
        );
      },
    );
  }
}
