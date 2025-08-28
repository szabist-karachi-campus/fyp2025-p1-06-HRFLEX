import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

class EmployeeSigninViewmodel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool? isLoading;

  bool password_visiblity = true;

  EmployeeSigninViewmodel() {
    if (kDebugMode) {
      // emailController.text = "shaheerprojectsflutter@gmail.com";
      // passwordController.text = "rtj7g19p";

      // emailController.text = "unknowusers420@gmail.com";
      // passwordController.text = "x7z6omje";

      // emailController.text = "travelandlove109@gmail.com";
      // passwordController.text = "muy52kyl";

      emailController.text = "m.shaheershahid12@gmail.com";
      passwordController.text = "yxn1jelq";
    }
  }

  void passwordIsVisible() {
    password_visiblity = !password_visiblity;
    notifyListeners();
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

  String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Please enter your password';
    }
    return null;
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  Future<void> signInFun(
      String email, String password, BuildContext context) async {
    try {
      isLoading = true;
      notifyListeners();
      SharedPreferences _prefs = await SharedPreferences.getInstance();
      await AuthRepository().employeeSignIn(email, password).then(
        (value) async {
          log(value.toString());
          if (value[0] == true) {
            _prefs.setBool("employeeLogIn", true);
            await OneSignal.User.pushSubscription.optIn();

            if (value[1] == "hr") {
              isLoading = false;
              notifyListeners();
              Navigator.of(context)
                  .pushNamedAndRemoveUntil('/employee', (_) => false);
            } else if (value[1] == "employee") {
              isLoading = false;
              notifyListeners();
              Navigator.of(context)
                  .pushNamedAndRemoveUntil('/employee', (_) => false);
            } else {
              isLoading = false;
              notifyListeners();
              Navigator.of(context)
                  .pushNamedAndRemoveUntil('/employee', (_) => false);
            }

            log("logged In");
          } else if (value[0] == "wrong credentials") {
            isLoading = false;
            notifyListeners();
            CommonWidgets().snackBar("wrong credentials", context);
          } else {
            isLoading = false;
            notifyListeners();
            CommonWidgets().snackBar("unknown error", context);
          }
        },
      );
    } on TimeoutException {
      isLoading = false;
      notifyListeners();
      CommonWidgets().snackBar("Request Timeout", context);
    } catch (e) {
      log(e.toString());
      isLoading = false;
      notifyListeners();
      CommonWidgets().snackBar("Somthing went Wrong", context);
    }
  }
}
