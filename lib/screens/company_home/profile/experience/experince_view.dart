import 'package:flutter/material.dart';
import 'package:hrflex/screens/company_home/profile/experience/experince_viewModel.dart';
import 'package:stacked/stacked.dart';

class ExperinceView extends StatelessWidget {
  const ExperinceView({super.key});

  @override
  Widget build(context) {
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => ExperinceViewmodel(),
      builder: (context, viewModel, child) {
        return Container(
          child: Center(
            child: Text("Experince"),
          ),
        );
      },
    );
  }
}
