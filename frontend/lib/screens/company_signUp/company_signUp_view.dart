import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hrflex/screens/company_signUp/company_signUp_viewModel.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:stacked/stacked.dart';

import '../../common/apptheme.dart';
import '../../common/common_widgets.dart';

class CompanySignupView extends StatelessWidget {
  const CompanySignupView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => CompanySignupViewmodel(),
      // onDispose: (viewModel) => viewModel.dispose(),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.white,
              body: SingleChildScrollView(
                child: Form(
                  key: viewModel.formKey,
                  child: Column(
                    children: [
                      // logo
                      CommonWidgets().AppLogo(height * 0.1, height * 0.08),
                      // title
                      const Text(
                        textAlign: TextAlign.center,
                        "Welcome! \n to HRFlex",
                        style: TextStyle(
                            color: secondary,
                            fontWeight: FontWeight.w700,
                            fontFamily: "Urbanist",
                            fontSize: 36),
                      ),
                      SizedBox(height: height * 0.03),

                      // company name input
                      CommonWidgets().Input(
                          icon: "Profile.svg",
                          height: height,
                          width: width,
                          fun: viewModel.nameValidator,
                          controller: viewModel.companyName,
                          hintText: "Company Name",
                          keyboardType: TextInputType.name,verticalPadding: 18),
                      SizedBox(height: height * 0.02),

                      // company email input
                      CommonWidgets().Input(
                          icon: "Message.svg",
                          height: height,
                          width: width,
                          fun: viewModel.emailValidator,
                          controller: viewModel.companyEmail,
                          hintText: "Company Email",
                          keyboardType: TextInputType.emailAddress,verticalPadding: 18),
                      SizedBox(height: height * 0.02),

                      // password input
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

                      // confirm password
                      CommonWidgets().Passwordnput(
                          height: height,
                          width: width,
                          fun: viewModel.validateconfirmPassword,
                          controller: viewModel.companyConfirmPassword,
                          hintText: "Confirm Password",
                          obscureText: viewModel.Confirm_password_visiblity,
                          passFun: () {
                            viewModel.confirmPasswordIsVisible();
                          }),
                      SizedBox(height: height * 0.02),

                      // Button
                      CommonWidgets().PrimaryButton(
                        height * 0.065,
                        width,
                        "Register my Company",
                        primaryBtnColor,
                        Colors.white,
                        () {
                          bool isvalidated =
                              viewModel.formKey.currentState!.validate();
                          if (isvalidated == true) {
                            viewModel.SignUp(
                                context,
                                viewModel.companyName.text,
                                viewModel.companyEmail.text,
                                viewModel.companyPassword.text);
                          }
                        },
                      ),
                      const SizedBox(height: 12),

                      // sign In button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Already have an account? "),
                          InkWell(
                              onTap: () {
                                Navigator.pushNamed(context, "/company_signIn");
                              },
                              child: const Text(
                                "Sign In",
                                style: TextStyle(color: Colors.blue),
                              )),
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset("assets/svg/andsign.svg"),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: height * 0.015, vertical: 10),
                            child: Text("or",
                                style: TextStyle(
                                    fontFamily: "urbanist", fontSize: 18)),
                          ),
                          SvgPicture.asset("assets/svg/orsign.svg"),
                        ],
                      ),

                      Container(
                        margin: EdgeInsets.only(bottom: height * 0.02),
                        child: InkWell(
                          onTap: () => viewModel.googleSignInFun(context),
                          child: Container(
                            height: height * 0.05,
                            width: width * 0.5,
                            decoration: BoxDecoration(
                                color: Color.fromRGBO(236, 233, 236, 100),
                                borderRadius: BorderRadius.circular(8)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset("assets/svg/google.svg"),
                                SizedBox(width: 10),
                                Text(
                                  "Google",
                                  style: TextStyle(
                                      fontFamily: "urbanist",
                                      fontWeight: FontWeight.w500),
                                )
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            viewModel.isLoading == true
                ? CommonWidgets().loadingAnimation(height, width)
                : Container(),
          ],
        );
      },
    );
  }
}
