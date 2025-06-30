import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/screens/Attendance/Company_Attendance/view_attendance/view_attendance_viewModel.dart';
import 'package:hrflex/screens/inital_setup/add_location/widgets.dart';
import 'package:stacked/stacked.dart';

class ViewAttendanceView extends StatelessWidget {
  String? role;
   ViewAttendanceView(this.role,{super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ViewAttendanceViewmodel(),
      onViewModelReady: (viewModel) => viewModel.onReady(context),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: Size(width, appBarHeight),
            child: CommonWidgets().shadowAppBar(context, "Attendance Location"),
          ),
          body: Column(
            children: [
              ...List.generate(
                viewModel.allLocations.length,
                (index) {
                  return InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, "/view_shifts", arguments: {
                        'role': role,
                        'shifts': viewModel.allLocations[index].shifts,
                      });
                    },
                    child: AddLocationWidgets().locationWidget(
                        context,
                        height,
                        width,
                        viewModel.allLocations[index].addressTitle,
                        viewModel.allLocations[index].address,
                        viewModel.allLocations[index].isDefault),
                  );
                },
              )
            ],
          ),
        );
      },
    );
  }
}
