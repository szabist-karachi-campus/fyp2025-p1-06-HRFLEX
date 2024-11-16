import 'package:flutter/cupertino.dart';
import 'package:stacked/stacked.dart';

import '../../common/apptheme.dart';

class OtpVerificationViewmodel extends BaseViewModel {
  FocusNode focusNode1 = FocusNode();
  FocusNode focusNode2 = FocusNode();
  FocusNode focusNode3 = FocusNode();
  FocusNode focusNode4 = FocusNode();
  Color borderColor1 = borderColor_nonActive;
  Color borderColor2 = borderColor_nonActive;
  Color borderColor3 = borderColor_nonActive;
  Color borderColor4 = borderColor_nonActive;

  void onFocusChange() {
    borderColor1 =
        focusNode1.hasFocus ? borderColor_Active : borderColor_nonActive;
    borderColor2 =
        focusNode2.hasFocus ? borderColor_Active : borderColor_nonActive;
    borderColor3 =
        focusNode3.hasFocus ? borderColor_Active : borderColor_nonActive;
    borderColor4 =
        focusNode4.hasFocus ? borderColor_Active : borderColor_nonActive;

    notifyListeners();
  }

  void onready() {
    focusNode1.addListener(onFocusChange);
    focusNode2.addListener(onFocusChange);
    focusNode3.addListener(onFocusChange);
    focusNode4.addListener(onFocusChange);
  }

  @override
  void dispose() {
    focusNode1.removeListener(onFocusChange);
    focusNode1.dispose();

    focusNode2.removeListener(onFocusChange);
    focusNode2.dispose();

    focusNode3.removeListener(onFocusChange);
    focusNode3.dispose();

    focusNode4.removeListener(onFocusChange);
    focusNode4.dispose();

    super.dispose();
  }
}
