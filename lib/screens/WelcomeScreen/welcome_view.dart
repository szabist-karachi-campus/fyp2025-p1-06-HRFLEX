import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/WelcomeScreen/welcome_viewModel.dart';
import 'package:stacked/stacked.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => WelcomeViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: backgroundColor,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // logo
              CommonWidgets().AppLogo(height * 0.1, height * 0.015),

              // title
              const Text("HRFLEX",
                  style: TextStyle(
                      fontFamily: "MerriweatherSans",
                      fontStyle: FontStyle.italic,
                      fontSize: 54)),
            ],
          ),
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
                gradient: LinearGradient(
                    colors: [primaryLinear1, primaryLinear2],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(38),
                    topRight: Radius.circular(38))),
            height: height * 0.38,
            child: Column(
              children: [
                SizedBox(height: height * 0.020),
                const Text(
                  "Welcome! 12",
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontFamily: "Urbanist",
                      color: Colors.white,
                      fontSize: 32),
                ),
                SizedBox(height: height * 0.01),
                Container(
                  padding: EdgeInsets.only(top: height * 0.02),
                  alignment: Alignment.bottomLeft,
                  margin: EdgeInsets.symmetric(horizontal: width * 0.1),
                  child: const Text(
                    "Join us as",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        fontFamily: "Urbanist",
                        color: Colors.white),
                  ),
                ),
                Container(
                  height: height * 0.2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CommonWidgets().PrimaryButton(
                        height * 0.065,
                        width,
                        "Company",
                        Colors.white,
                        Colors.black,
                        () {
                          Navigator.pushNamed(context, "/company_signUp");
                        },
                      ),
                      CommonWidgets().PrimaryButton(
                        height * 0.065,
                        width,
                        "Employee",
                        Colors.white,
                        Colors.black,
                        () {
                          Navigator.pushNamed(context, "/employee_signin");
                          // Navigator.pushNamed(context, "/subscription_screen");
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
