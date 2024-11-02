import 'package:flutter/material.dart';
import 'package:hrflex/screens/company_home/dashboard/dashboard_viewModel.dart';
import 'package:stacked/stacked.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => DashboardViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          body: Center(child: Text("Dashboard!"),),
        );
      },
    );
  }
}
