import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/leave_request.dart';
import 'package:hrflex/repositories/leave_request_repository.dart';
import 'package:hrflex/screens/Leave_Request/all_leave_request/all_leave_request_widget.dart';
import 'package:hrflex/screens/Leave_Request/all_leave_request/all_request_leave_viewModel.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class AllRequestLeaveView extends StatelessWidget {
  const AllRequestLeaveView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => AllRequestLeaveViewmodel(),
      onViewModelReady: (viewModel) => viewModel.onready(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
              preferredSize: Size(width, appBarHeight),
              child:
                  CommonWidgets().appBar(context, "All Leave Request", true)),
          body: Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: Column(
              children: [
                SizedBox(height: height * 0.02),

                // Wrapping FutureBuilder in an Expanded widget
                Flexible(
                  child: FutureBuilder<List<LeaveRequest>>(
                    future: LeaveRequestRepository().getEmployeeleavesRequests(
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
                        return CommonWidgets().italicText(
                            text: "No Leave Requests",
                            fontSize: 16,
                            fontweight: FontWeight.w500,
                            color: Colors.black);
                      } else {
                        List<LeaveRequest> leaveRequests = snapshot.data!;
                        return ListView.builder(
                          itemCount: leaveRequests.length,
                          itemBuilder: (context, index) {
                            return AllLeaveRequestWidget().LeaveWidget(
                                width,
                                height,
                                DateFormat("DD-MMM-yyyy").format(DateTime.parse(
                                    viewModel
                                        .leaveRequests[index].requestSentAt)),
                                viewModel.leaveRequests[index].receiverHrEmail,
                                viewModel.leaveRequests[index].leaveStatus);
                          },
                        );
                      }
                    },
                  ),
                ),

                InkWell(
                  onTap: () async {
                    final result = await Navigator.pushNamed(
                        context, "/add_request_leave");
                    if (result != null) {
                      viewModel.onready();
                      viewModel.notifyListeners();
                    }
                  },
                  child: Container(
                    height: height * 0.05,
                    width: width,
                    decoration: BoxDecoration(
                        border: Border.all(color: primaryLinear2),
                        borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add,
                          color: primaryBtnColor,
                          size: height * 0.03,
                        ),
                        CommonWidgets().text(
                            text: "Request Leave",
                            fontSize: 15,
                            fontweight: FontWeight.w500,
                            color: primaryLinear2),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: height * 0.02),
              ],
            ),
          ),
        );
      },
    );
  }
}
