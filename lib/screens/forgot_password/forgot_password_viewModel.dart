import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:stacked/stacked.dart';

class ForgotPasswordViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  String CodedEmail = "";
  bool isLoading = false;

  ForgotPasswordViewmodel() {
    if (kDebugMode) {
      emailController.text = "m.shaheershahid1@gmail.com";
    }
  }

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
    emailController.dispose();
  }

  void forgotFun(String email, BuildContext context) async {
    try {
      isLoading = true;
      notifyListeners();
      await AuthRepository().forgotPassword(email).then(
        (value) {
          if (value == true) {
            isLoading = false;
            notifyListeners();
            Navigator.pushNamed(context, "/otp_verification",
                arguments: {"message": email});
          } else if (value == "User not found") {
            isLoading = false;
            notifyListeners();
            CommonWidgets().snackBar("User not found", context);
          } else {
            isLoading = false;
            notifyListeners();
            CommonWidgets().snackBar("Unknown error", context);
          }
        },
      );
    } catch (e) {
      log(e.toString());
    }
  }
}
