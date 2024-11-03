import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class SplashScreenViewmodel extends BaseViewModel {
  bool? isOnBoarding;

  Future<void> onReady(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isOnBoarding = prefs.getBool("isOnBoard") ?? false;
    await Future.delayed(
        const Duration(seconds: 2),
        () => Navigator.of(context).pushReplacementNamed(
            isOnBoarding == false ? "/onboarding" : "/welcome"));
  }
}
