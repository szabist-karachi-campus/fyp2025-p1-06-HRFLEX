import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/screens/SplashScreen/splash_screen_viewModel.dart';
import 'package:stacked/stacked.dart';

import 'package:flutter_svg/flutter_svg.dart';

class SplashScreenView extends StatelessWidget {
  const SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => SplashScreenViewmodel(),
      onViewModelReady: (viewModel) => viewModel.onReady(context),
      builder: (context, viewModel, child) {
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [primaryLinear1, primaryLinear2]),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: SvgPicture.asset("assets/svg/logo.svg"),
                  ),
                  Text(
                    "HRFLEX",
                    style: TextStyle(
                        fontFamily: "MerriweatherSans",
                        fontStyle: FontStyle.italic,
                        fontSize: 64,
                        color: Colors.white),
                  ),


                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
