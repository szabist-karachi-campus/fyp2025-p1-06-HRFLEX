

import 'package:flutter/cupertino.dart';
import 'package:stacked/stacked.dart';

class CompanySignupViewmodel extends BaseViewModel{

  TextEditingController companyName = TextEditingController();
  TextEditingController companyEmail = TextEditingController();
  TextEditingController companyPassword = TextEditingController();
  TextEditingController companyConfirmPassword = TextEditingController();

  bool password_visiblity = false;
  bool Confirm_password_visiblity = false;


  void passwordIsVisible(){
    password_visiblity =!password_visiblity;
    notifyListeners();
  }

  void confirmPasswordIsVisible(){
    Confirm_password_visiblity =!Confirm_password_visiblity;
    notifyListeners();
  }

}