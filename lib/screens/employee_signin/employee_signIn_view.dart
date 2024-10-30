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
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => EmployeeSigninViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                CommonWidgets().AppLogo(height * 0.1, height * 0.15),
                const Text(
                  "Sign In to Continue",
                  style: TextStyle(
                      color: secondary,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Urbanist",
                      fontSize: 24),
                ),
                SizedBox(height: height * 0.045),
                CommonWidgets().Input(
                  controller: viewModel.controller,
                  hintText: "Email",
                  icon: "Profile.svg",
                  keyboardType: TextInputType.emailAddress,
                  width: width,
                  height: 60,
                  fun: (p0) {},
                ),
                SizedBox(height: height * 0.025),
                CommonWidgets().Passwordnput(
                  height: height,
                  width: width,
                  fun: (p0) {},
                  controller: viewModel.passwordController,
                  hintText: "Password",
                  obscureText: viewModel.password_visiblity,
                  passFun: () {
                    viewModel.passwordIsVisible();
                  },
                ),
                SizedBox(height: height * 0.035),
                CommonWidgets().PrimaryButton(height * 0.065, width, "Sign In",
                    primaryBtnColor, Colors.white, () {})
              ],
            ),
          ),
        );
      },
    );
  }
}
