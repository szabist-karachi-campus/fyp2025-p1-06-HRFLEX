import 'package:flutter/material.dart';
import 'package:hrflex/screens/company_home/profile/profile_viewModel.dart';
import 'package:stacked/stacked.dart';

class ProfiletabView extends StatelessWidget {
  const ProfiletabView({super.key});

  @override
  Widget build(context) {
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => ProfileViewmodel(),
      builder: (context, viewModel, child) {
        return Container(
          child: Center(
            child: Text("Profile"),
          ),
        );
      },
    );
  }
}
