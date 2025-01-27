import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/screens/Leave_Request/add_leave_request/add_leave_request_viewModel.dart';
import 'package:stacked/stacked.dart';

class AddLeaveRequestView extends StatelessWidget {
  const AddLeaveRequestView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => AddLeaveRequestViewmodel(),
      builder: (context, viewModel, child) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.white,
              appBar: PreferredSize(
                  preferredSize: Size(width, appBarHeight),
                  child: CommonWidgets()
                      .appBar(context, "Add Request Leave", true)),
              body: SingleChildScrollView(
                child: Form(
                  key: viewModel.formKey,
                  child: Column(
                    children: [
                      SizedBox(height: height * 0.02),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                        width: width,
                        height: height * 0.08,
                        decoration: BoxDecoration(
                            boxShadow: [CommonWidgets().shadowBorder()],
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12)),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding:
                                EdgeInsets.symmetric(horizontal: width * 0.04),
                            child: CommonWidgets().text(
                                text:
                                    "To: ${GlobalizationEmployee.employee!.company}'s HR",
                                fontSize: 16,
                                fontweight: FontWeight.w600,
                                color: Colors.black),
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.02),
                      Container(
                        margin: EdgeInsetsDirectional.symmetric(
                            horizontal: width * 0.06),
                        height: height * 0.4,
                        width: width,
                        decoration: BoxDecoration(
                            boxShadow: [CommonWidgets().shadowBorder()],
                            color: Theme.of(context).scaffoldBackgroundColor,
                            borderRadius: BorderRadius.circular(12)),
                        child: TextFormField(
                          controller: viewModel.emailContent,
                          validator: viewModel.validateEmailBody,
                          maxLines: null,
                          expands: true,
                          keyboardType: TextInputType.multiline,
                          decoration: InputDecoration(
                            hintStyle: TextStyle(color: Colors.black38),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: height * 0.025,
                              horizontal: width * 0.04,
                            ),
                            hintText: "Enter Email Body",
                            fillColor: searchBar,
                            enabledBorder: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: Colors.grey.shade200),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: Colors.grey.shade200),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: Colors.red.shade200),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: Colors.red.shade200),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            errorStyle: const TextStyle(
                                fontFamily: "Urbanist", color: Colors.red),
                          ),
                          textInputAction: TextInputAction.newline,
                          style: const TextStyle(fontSize: 15.0),
                          textAlignVertical: TextAlignVertical.top,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: Container(
                margin: EdgeInsets.symmetric(vertical: height * 0.02),
                child: CommonWidgets().PrimaryButton(
                  height * 0.065,
                  width,
                  "Submit Request",
                  primaryLinear1,
                  Colors.white,
                  () {
                    viewModel.sentRequest(context, viewModel.emailContent.text);
                  },
                ),
              ),
            ),
            viewModel.isLoading == true
                ? CommonWidgets().loadingAnimation(height, width)
                : Container(),
          ],
        );
      },
    );
  }
}
