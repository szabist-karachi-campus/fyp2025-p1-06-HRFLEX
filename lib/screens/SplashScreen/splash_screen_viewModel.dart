import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class SplashScreenViewmodel extends BaseViewModel {
  Future<void> onReady(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 10),
        () => Navigator.of(context).pushReplacementNamed("/home"));
  }
}
