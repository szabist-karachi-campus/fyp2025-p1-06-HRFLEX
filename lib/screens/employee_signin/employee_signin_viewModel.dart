

import 'package:flutter/cupertino.dart';
import 'package:stacked/stacked.dart';

class EmployeeSigninViewmodel extends BaseViewModel{

  TextEditingController controller = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool password_visiblity = false;


  void passwordIsVisible(){
   password_visiblity =!password_visiblity;
   notifyListeners();
  }
}