import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/all_employee/all_employee_viewModel.dart';
import 'package:stacked/stacked.dart';

class AllEmployeeView extends StatelessWidget {
  String role;
  AllEmployeeView(this.role);
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => AllEmployeeViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          key: scaffoldKey,
          appBar: role == "emp"
              ? PreferredSize(
                  preferredSize: Size(width, appBarHeight),
                  child: CommonWidgets()
                      .appBarProfile(width, height, scaffoldKey, ""))
              : AppBar(),
          drawer: Drawer(),
        );
      },
    );
  }
}
