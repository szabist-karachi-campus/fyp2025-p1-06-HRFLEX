import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/screens/PopScreens/welcome/welcome_viewModel.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:stacked/stacked.dart';

class WelcomePopUpView extends StatelessWidget {
  const WelcomePopUpView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.nonReactive(
      onViewModelReady: (viewModel) => viewModel.onReady(context),
      viewModelBuilder: () => WelcomePopUpViewmodel(),
      builder: (context, viewModel, child) {
        return PopScope(
          canPop: false,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Container(
              width: double.infinity,
              height: double.infinity,
              child: Center(
                child: Container(
                  height: height * 0.58,
                  width: width * 0.85,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(56),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: height * 0.05),
                      Image.asset(
                        "assets/png/account_verified.png",
                        height: height * 0.2,
                      ),
                      SizedBox(height: height * 0.035),
                      Column(
                        children: [
                          Text(
                            textAlign: TextAlign.center,
                            "Congratulations!",
                            style: const TextStyle(
                                fontFamily: "Urbanist",
                                color: primaryLinear2,
                                fontWeight: FontWeight.w700,
                                fontSize: 32),
                          ),
                          SizedBox(height: height * 0.02),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text(
                              textAlign: TextAlign.center,
                              "Your Company has been registered.\nAn Email has sent for verification.\nRedirecting to Sign In Page",
                              style: const TextStyle(
                                fontFamily: "Urbanist",
                                color: Color.fromRGBO(33, 33, 33, 1),
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height:  height * 0.03),
                      LoadingAnimationWidget.hexagonDots(
                          color: primaryLinear2, size: 50),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
