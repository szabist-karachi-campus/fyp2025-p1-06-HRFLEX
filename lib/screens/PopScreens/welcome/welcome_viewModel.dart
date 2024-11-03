import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class WelcomePopUpViewmodel extends BaseViewModel {
  Future<void> onReady(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 5),
        () => Navigator.of(context).pushReplacementNamed("/company_signIn"));
  }
}
