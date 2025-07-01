import 'dart:developer';

import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/repositories/local_storage_repository/onboarding_local_Storage_repo.dart';
import 'package:hrflex/screens/onboarding_Screen/onboard_viewModel.dart';
import 'package:hrflex/screens/onboarding_Screen/widget/onboarding_widget.dart';
import 'package:stacked/stacked.dart';

class OnboardView extends StatelessWidget {
  const OnboardView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => OnboardViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: Stack(
            children: [
              PageView(
                physics: NeverScrollableScrollPhysics(),
                onPageChanged: (index) {
                  viewModel.index = index;
                  viewModel.notifyListeners();
                },
                controller: viewModel.pageController,
                children: [
                  OnboardingWidget().page(
                      height,
                      width,
                      context,
                      "Next",
                      "Simplify HR Tasks",
                      "Effortlessly manage attendance, leave, and tasks with HRFlex, keeping your team organized and focused.",
                      "assets/svg/onboard1.svg", () {
                    log("NEXT");
                    log(viewModel.index.toString());
                    if (viewModel.index < 3) {
                      viewModel.pageController.animateToPage(
                        1,
                        duration: Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                    }
                  }),
                  OnboardingWidget().page(
                      height,
                      width,
                      context,
                      "Next",
                      "Collaborate Smoothly",
                      "Stay connected with real-time messaging and ticketing. HRFlex streamlines team collaboration.",
                      "assets/svg/onboard2.svg", () {
                    log(viewModel.index.toString());
                    if (viewModel.index < 3) {
                      viewModel.pageController.animateToPage(
                        2,
                        duration: Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                    }
                  }),
                  OnboardingWidget().page(
                      height,
                      width,
                      context,
                      "Get Started",
                      "Ready to Get Started?",
                      "Let HRFlex take your Company to the next level. Join now and experience the future of management.",
                      "assets/svg/onboard3.svg", () {
                    log(viewModel.index.toString());
                    if (viewModel.index < 3) {
                      viewModel.pageController.animateToPage(
                        3,
                        duration: Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                      OnboardingLocalStorageRepo().setOnbsoardingStatus();
                      Navigator.pushNamedAndRemoveUntil(
                          context, "/welcome", (route) => false);
                    }
                  }),
                ],
              ),
              Positioned(
                  right: 0,
                  left: 0,
                  bottom: height * 0.05,
                  child: DotsIndicator(
                      mainAxisAlignment: MainAxisAlignment.center,
                      reversed: false,
                      dotsCount: 3,
                      position: viewModel.index,
                      decorator: DotsDecorator(
                        color: Colors.grey,
                        activeColor: Colors.blue,
                        size: const Size.square(8.0),
                        activeSize: const Size(18.0, 8.0),
                        activeShape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5.0)),
                      )))
            ],
          ),
        );
      },
    );
  }
}
