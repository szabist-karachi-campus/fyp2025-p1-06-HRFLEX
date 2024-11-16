import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/otp_verfication/otp_verification_viewModel.dart';
import 'package:stacked/stacked.dart';

import '../../common/apptheme.dart';

class OtpVerficationView extends StatelessWidget {
  const OtpVerficationView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => OtpVerificationViewmodel(),
      // onViewModelReady: (viewModel) => viewModel.onready(),
      onDispose: (viewModel) => viewModel.dispose(),
      builder: (context, model, child) {
        double appBarHeight = AppBar().preferredSize.height;
        return PopScope(
          canPop: false,
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: PreferredSize(
                preferredSize: Size(double.infinity, appBarHeight),
                child: CommonWidgets().appBar(
                  context,
                  "OTP Code Verification",
                )),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: height * 0.12,
                  ),
                  const Text(
                    "Verification Code sent to m******@gmail.com",
                    style: const TextStyle(
                        fontFamily: "Urbanist",
                        fontWeight: FontWeight.w500,
                        fontSize: 15),
                  ),
                  Form(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: width * 0.05, vertical: height * 0.06),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: height * 0.075,
                            width: width * 0.21,
                            decoration: BoxDecoration(
                                color: searchBar,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: model.borderColor1)),
                            child: TextFormField(
                              focusNode: model.focusNode1,
                              onChanged: (value) {
                                if (value.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                }
                              },
                              decoration: const InputDecoration(
                                  border: InputBorder.none),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontFamily: "Urbanist",
                                  fontWeight: FontWeight.w700,
                                  fontSize: 24),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(1),
                                FilteringTextInputFormatter.digitsOnly
                              ],
                            ),
                          ),
                          Container(
                            height: height * 0.075,
                            width: width * 0.21,
                            decoration: BoxDecoration(
                                color: searchBar,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: model.borderColor2)),
                            child: TextFormField(
                              focusNode: model.focusNode2,
                              onChanged: (value) {
                                if (value.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                } else if (value.isEmpty) {
                                  FocusScope.of(context).previousFocus();
                                }
                              },
                              decoration: const InputDecoration(
                                  border: InputBorder.none),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontFamily: "Urbanist",
                                  fontWeight: FontWeight.w700,
                                  fontSize: 24),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(1),
                                FilteringTextInputFormatter.digitsOnly
                              ],
                            ),
                          ),
                          Container(
                            height: height * 0.075,
                            width: width * 0.21,
                            decoration: BoxDecoration(
                                color: searchBar,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: model.borderColor3)),
                            child: TextField(
                              focusNode: model.focusNode3,
                              onChanged: (value) {
                                if (value.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                } else if (value.length == 0) {
                                  FocusScope.of(context).previousFocus();
                                }
                              },
                              decoration: const InputDecoration(
                                  border: InputBorder.none),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontFamily: "Urbanist",
                                  fontWeight: FontWeight.w700,
                                  fontSize: 24),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(1),
                                FilteringTextInputFormatter.digitsOnly
                              ],
                            ),
                          ),
                          Container(
                            height: height * 0.075,
                            width: width * 0.21,
                            decoration: BoxDecoration(
                                color: searchBar,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: model.borderColor4)),
                            child: TextField(
                              focusNode: model.focusNode4,
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  FocusScope.of(context).previousFocus();
                                }
                              },
                              decoration: const InputDecoration(
                                  border: InputBorder.none),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontFamily: "Urbanist",
                                  fontWeight: FontWeight.w700,
                                  fontSize: 24),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(1),
                                FilteringTextInputFormatter.digitsOnly
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Text(
                    "OTP will be expire in 5 mins",
                    style: const TextStyle(
                        fontFamily: "Urbanist",
                        fontWeight: FontWeight.w500,
                        fontSize: 16),
                  ),
                  SizedBox(
                    height: height * 0.08,
                  ),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      margin: EdgeInsets.only(
                        left: width * 0.04,
                        right: width * 0.04,
                      ),
                      height: height * 0.075,
                      decoration: BoxDecoration(
                          color: primaryLinear2,
                          borderRadius: BorderRadius.circular(32)),
                      child: Center(
                        child: Text(
                          "Verify",
                          style: const TextStyle(
                              color: Colors.white,
                              fontFamily: "Urbanist",
                              fontSize: 18,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
