import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/otp_verfication/otp_verification_viewModel.dart';
import 'package:stacked/stacked.dart';

import '../../common/apptheme.dart';

class OtpVerficationView extends StatelessWidget {
  String email;
  OtpVerficationView({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => OtpVerificationViewmodel(email),
      onViewModelReady: (viewModel) => viewModel.onready(),
      builder: (context, model, child) {
        double appBarHeight = AppBar().preferredSize.height;
        return PopScope(
          canPop: false,
          child: Stack(
            children: [
              Scaffold(
                backgroundColor: Colors.white,
                appBar: PreferredSize(
                    preferredSize: Size(double.infinity, appBarHeight),
                    child: CommonWidgets()
                        .appBar(context, "OTP Code Verification", true)),
                body: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: height * 0.12,
                      ),
                      Text(
                        textAlign: TextAlign.center,
                        "Verification Code sent to ${model.mappedEmail}",
                        maxLines: 2,
                        style: TextStyle(
                            fontFamily: "Urbanist",
                            fontWeight: FontWeight.w500,
                            fontSize: 15),
                      ),
                      Form(
                        key: model.formKey,
                        child: Container(
                          margin: EdgeInsets.symmetric(vertical: height * 0.06),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(4, (index) {
                              return Container(
                                height: height * 0.08,
                                width: width * 0.2,
                                margin: EdgeInsets.symmetric(
                                    horizontal: width * 0.015),
                                child: TextFormField(
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return '';
                                    }
                                    if (!RegExp(r'^[0-9]$').hasMatch(value)) {
                                      return '';
                                    }
                                    return null;
                                  },
                                  controller: model.controllers[index],
                                  focusNode: model.focusNodes[index],
                                  keyboardType: TextInputType.number,
                                  textInputAction: index == 3
                                      ? TextInputAction.done
                                      : TextInputAction.next,
                                  textAlign: TextAlign.center,
                                  maxLength: 1,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  onChanged: (value) => model.onTextChanged(
                                      value, index, context),
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  decoration: InputDecoration(
                                    counterText: '',
                                    filled: true,
                                    fillColor: Colors.grey[200],
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide.none,
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide:
                                          BorderSide(color: primaryLinear2),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide(
                                          color: Colors.red.shade200),
                                    ),
                                    errorStyle: TextStyle(
                                        height: 0,
                                        fontSize:
                                            0), // Completely hide error text
                                    errorMaxLines: 1,
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                      const Text(
                        "OTP will be expire in 5 mins",
                        style: TextStyle(
                            fontFamily: "Urbanist",
                            fontWeight: FontWeight.w500,
                            fontSize: 16),
                      ),
                      SizedBox(
                        height: height * 0.08,
                      ),
                      InkWell(
                        onTap: () {
                          final success =
                              model.formKey.currentState!.validate();
                          if (success) {
                            // model.verifyFun(model.otp1.text, model.otp2.text,
                            //     model.otp3.text, model.otp4.text);
                            // log("success");
                            // print(model.getOtp());
                            model.otpVerficationFun(
                                context, email, model.getOtp());
                          }
                        },
                        child: Container(
                          margin: EdgeInsets.only(
                            left: width * 0.04,
                            right: width * 0.04,
                          ),
                          height: height * 0.075,
                          decoration: BoxDecoration(
                              color: primaryLinear2,
                              borderRadius: BorderRadius.circular(32)),
                          child: const Center(
                            child: Text(
                              "Verify",
                              style: TextStyle(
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
              model.isLoading == true
                  ? CommonWidgets()
                      .loadingAnimation(height + appBarHeight, width)
                  : Container(),
            ],
          ),
        );
      },
    );
  }
}
