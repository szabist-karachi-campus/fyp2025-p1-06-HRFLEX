import 'package:flutter/material.dart';
import 'package:hrflex/screens/employee_home/employee_home_view_model.dart';
import 'package:stacked/stacked.dart';

class EmployeeHomeView extends StatelessWidget {
  const EmployeeHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => EmployeeHomeViewModel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: AppBar(),
          drawer: Drawer(),
        );
      },
    );
  }
}
