import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/Leave_Request/all_leave_request/all_leave_request_widget.dart';
import 'package:hrflex/screens/Leave_Request/all_leaves/all_leaves_viewModel.dart';
import 'package:hrflex/screens/Leave_Request/all_leaves/all_leaves_widget.dart';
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
          appBar: PreferredSize(
              preferredSize: Size(width, appBarHeight),
              child:
                  CommonWidgets().appBar(context, "All Leave Requests", true)),
          body: Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: Column(
              children: [
                AllLeavesWidget().LeaveWidget(width, height, "01-02-2002",
                    "m.saheershahid12@gmail.com", "pending"),
              ],
            ),
          ),
        );
      },
    );
  }
}
