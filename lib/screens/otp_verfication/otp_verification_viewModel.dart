import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/repositories/auth_repository.dart';
import 'package:stacked/stacked.dart';

class OtpVerificationViewmodel extends BaseViewModel {
  String email;
  String mappedEmail = "";
  final formKey = GlobalKey<FormState>();
  final List<TextEditingController> controllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(4, (_) => FocusNode());
  bool isLoading = false;

  OtpVerificationViewmodel(this.email) {
    log(email.toString());
  }

  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }
    for (var focusNode in focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void onTextChanged(String value, int index, BuildContext context) {
    if (value.isNotEmpty && index < 3) {
      FocusScope.of(context)
          .requestFocus(focusNodes[index + 1]); // Move to the next field
    } else if (value.isEmpty && index > 0) {
      FocusScope.of(context)
          .requestFocus(focusNodes[index - 1]); // Move to the previous field
    }
  }

  String getOtp() {
    return controllers.map((controller) => controller.text).join();
  }

  void onready() {
    maskedEmail(email);
  }

  void maskedEmail(String email) {
    List<String> list = [];
    for (int i = 0; i < email.length; i++) {
      if (i < 4) {
        list.add(email[i]);
      } else if (i >= 4 && i < email.indexOf('@')) {
        list.add('*');
      } else {
        list.add(email[i]);
      }
    }
    mappedEmail = list.join();
    log(mappedEmail);
    notifyListeners();
  }

// OTP Verification Function
  Future<void> otpVerficationFun(
      BuildContext context, email, String otp) async {
    try {
      isLoading = true;
      notifyListeners();
      await AuthRepository().otpVerification(otp, email).then(
        (value) {
          isLoading = false;
          notifyListeners();
          if (value[0] == true) {
            Navigator.of(context).pushNamed('/welcome_popUp', arguments: {
              'from': 'otp',
              'to': value[1] == 'employee'
                  ? '/employee_signin'
                  : '/company_signIn',
              'icon': 'assets/png/account_verified.png',
              'title': 'Congratulations!',
              'subtitle':
                  'Your Password has been Reset.\nAn Email has sent with new password.\nRedirecting to SignIn Page'
            });
          } else {
            isLoading = false;
            notifyListeners();
            CommonWidgets().snackBar(value[0], context);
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
      CommonWidgets().snackBar("Something went wrong", context);
    }
  }
}
