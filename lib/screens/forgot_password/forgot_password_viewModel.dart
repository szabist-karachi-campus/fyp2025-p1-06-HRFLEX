import 'package:flutter/cupertino.dart';
import 'package:stacked/stacked.dart';

class ForgotPasswordViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();

  String? validateEmail(String? email) {
    if (email!.isEmpty) {
      return 'Please enter your email';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  @override
  void dispose() {
    super.dispose();
    email.dispose();
  }
}
