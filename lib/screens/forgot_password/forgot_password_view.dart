import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/forgot_password/forgot_password_viewModel.dart';
import 'package:stacked/stacked.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ForgotPasswordViewmodel(),
      // onDispose: (viewModel) => viewModel.dispose(),
      builder: (context, viewModel, child) {
        double appBatHeight = AppBar().preferredSize.height;
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
              preferredSize: Size(width, appBatHeight),
              child: CommonWidgets().appBar(context, "", true)),
          body: Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: Form(
              key: viewModel.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Find your account",
                    style: TextStyle(
                        fontSize: 30,
                        fontFamily: "Urbanist",
                        fontWeight: FontWeight.w600,
                        color: primaryLinear2),
                  ),
                  Text(
                    "Enter your registered email to continue.",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: "Urbanist",
                        fontWeight: FontWeight.w500,
                        color: primaryLinear2),
                  ),
                  SizedBox(height: 16),
                  CommonWidgets().Input(
                      icon: "Message.svg",
                      height: height,
                      width: width,
                      fun: viewModel.validateEmail,
                      controller: viewModel.email,
                      hintText: "Email Address",
                      keyboardType: TextInputType.emailAddress),
                  SizedBox(height: 20),
                  Text(
                    "You may receive Email notification from us for security and login purposes.",
                    style: TextStyle(
                        fontSize: 14,
                        fontFamily: "Urbanist",
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
                  ),
                  SizedBox(height: 20),
                  CommonWidgets().PrimaryButton(
                      50, width * 0, "Continue", primaryLinear2, Colors.white,
                      () {
                    var value = viewModel.formKey.currentState!.validate();
                    if (value) {
                      Navigator.pushNamed(context, "/otp_verification");
                    }
                  }),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
