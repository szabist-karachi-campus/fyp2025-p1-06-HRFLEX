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
    double appBatHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => ForgotPasswordViewmodel(),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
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
                      const Text(
                        "Find your account",
                        style: TextStyle(
                            fontSize: 30,
                            fontFamily: "Urbanist",
                            fontWeight: FontWeight.w600,
                            color: primaryLinear2),
                      ),
                      const Text(
                        "Enter your registered email to continue.",
                        style: TextStyle(
                            fontSize: 16,
                            fontFamily: "Urbanist",
                            fontWeight: FontWeight.w500,
                            color: primaryLinear2),
                      ),
                      const SizedBox(height: 16),
                      CommonWidgets().Input(
                          icon: "Message.svg",
                          height: height,
                          width: width,
                          fun: viewModel.validateEmail,
                          controller: viewModel.emailController,
                          hintText: "Email Address",
                          keyboardType: TextInputType.emailAddress,verticalPadding: 18),
                      const SizedBox(height: 20),
                      const Text(
                        "You may receive Email notification from us for security and login purposes.",
                        style: TextStyle(
                            fontSize: 14,
                            fontFamily: "Urbanist",
                            fontWeight: FontWeight.w500,
                            color: Colors.black),
                      ),
                      const SizedBox(height: 20),
                      CommonWidgets().PrimaryButton(50, width * 0, "Continue",
                          primaryLinear2, Colors.white, () {
                        var value = viewModel.formKey.currentState!.validate();
                        if (value) {
                          final success =
                              viewModel.formKey.currentState!.validate();
                          if (success) {
                            viewModel.forgotFun(
                                viewModel.emailController.text, context);
                          }
                        }
                      })
                    ],
                  ),
                ),
              ),
            ),
            viewModel.isLoading == true
                ? CommonWidgets().loadingAnimation(height + appBatHeight, width)
                : Container()
          ],
        );
      },
    );
  }
}
