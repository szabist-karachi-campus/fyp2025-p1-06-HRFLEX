import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/company_signIn/company_signIn_viewModel.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:stacked/stacked.dart';

class CompanySigninView extends StatelessWidget {
  const CompanySigninView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => CompanySigninViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Stack(children: [
              Form(
                key: viewModel.formKey,
                child: Column(
                  children: [
                    // Logo
                    CommonWidgets().AppLogo(height * 0.1, height * 0.15),

                    // title
                    const Text(
                      textAlign: TextAlign.center,
                      "Welcome back!",
                      style: TextStyle(
                          color: secondary,
                          fontWeight: FontWeight.w700,
                          fontFamily: "Urbanist",
                          fontSize: 32),
                    ),
                    SizedBox(height: height * 0.03),

                    // company email
                    CommonWidgets().Input(
                        icon: "Profile.svg",
                        height: height,
                        width: width,
                        fun: viewModel.validateEmail,
                        controller: viewModel.companyEmail,
                        hintText: "Company Email",
                        keyboardType: TextInputType.emailAddress),
                    SizedBox(height: height * 0.02),

                    // company password
                    CommonWidgets().Passwordnput(
                        height: height,
                        width: width,
                        fun: viewModel.validatePassword,
                        controller: viewModel.companyPassword,
                        hintText: "Password",
                        obscureText: viewModel.password_visiblity,
                        passFun: () {
                          viewModel.passwordIsVisible();
                        }),
                    SizedBox(height: height * 0.02),

                    // signIn button
                    CommonWidgets().PrimaryButton(
                      height * 0.065,
                      width,
                      "Sign In",
                      primaryBtnColor,
                      Colors.white,
                      () {
                        // Navigator.of(context).pushNamed("/company_home");
                        bool isValidate =
                            viewModel.formKey.currentState!.validate();
                        if (isValidate == true) {
                          viewModel.companySignIn(
                            viewModel.companyEmail.text,
                            viewModel.companyPassword.text,
                            context,
                          );
                        }
                      },
                    ),

                    // forgot password
                    TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, "/forgot_password");
                        },
                        child: const Text(
                          "I forgot my password",
                          style: TextStyle(
                              fontFamily: "Urbanist",
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: secondaryTextColor),
                        ))
                  ],
                ),
              ),
              viewModel.isLoading == true
                  ? CommonWidgets().loadingAnimation(height, width)
                  : Container(),
            ]),
          ),
        );
      },
    );
  }
}
