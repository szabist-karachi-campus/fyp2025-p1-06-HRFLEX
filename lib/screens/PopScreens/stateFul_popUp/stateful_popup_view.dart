import 'package:flutter/material.dart';
import 'package:hrflex/screens/PopScreens/stateFul_popUp/stateful_popup_viewModel.dart';
import 'package:stacked/stacked.dart';

class StatefulPopupView extends StatelessWidget {
  double height;
  double width;
  Widget body;

  StatefulPopupView(
      {required this.height, required this.width, required this.body});

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenwidth = MediaQuery.of(context).size.width;
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => StatefulPopupViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: screenwidth * 0.06),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(16)),
              height: height,
              child: body,
            ),
          ),
        );
      },
    );
  }
}
