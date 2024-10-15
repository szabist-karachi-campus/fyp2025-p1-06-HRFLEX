import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/employee_signin/employee_signin_viewModel.dart';
import 'package:hrflex/screens/employee_signin/widget.dart';
import 'package:stacked/stacked.dart';

class EmployeeSigninView extends StatelessWidget {
  const EmployeeSigninView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => EmployeeSigninViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          body: Column(
            children: [
              CommonWidgets().AppLogo(height * 0.1, height * 0.15),
              Text(
                "Sign In to Continue",
                style: TextStyle(
                    color: secondary,
                    fontWeight: FontWeight.w700,
                    fontFamily: "Urbanist",
                    fontSize: 24),
              ),
              EmployeeWidget().Input(height, width)
            ],
          ),
        );
      },
    );
  }
}
