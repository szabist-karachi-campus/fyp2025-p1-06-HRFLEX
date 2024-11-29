import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/add_employee/add_emoloyee_viewmodel.dart';
import 'package:stacked/stacked.dart';

class AddEmployeeView extends StatelessWidget {
  const AddEmployeeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => AddEmoloyeeViewmodel(),
      builder: (context, viewModel, child) {
        double height = MediaQuery.of(context).size.height;
        double width = MediaQuery.of(context).size.width;
        double appBatHeight = AppBar().preferredSize.height;
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
              preferredSize: Size(width, appBatHeight),
              child: CommonWidgets().appBar(context, "Add new Employee", true)),
          body: Stack(
            children: [
              Form(
                key: viewModel.formKey,
                child: Column(
                  children: [
                    CommonWidgets().Input(
                        icon: 'Profile.svg',
                        height: height,
                        width: width,
                        fun: viewModel.nameValidator,
                        controller: viewModel.employeeName,
                        hintText: "Employee Name",
                        keyboardType: TextInputType.name,verticalPadding: 18),

                    SizedBox(height: height * 0.04),

                    CommonWidgets().Input(
                        icon: "Message.svg",
                        height: height,
                        width: width,
                        fun: viewModel.emailValidator,
                        controller: viewModel.employeeEmail,
                        hintText: "Employee Email",
                        keyboardType: TextInputType.emailAddress,
                        verticalPadding: 18),

                    SizedBox(height: height * 0.04),

                    // Gender
                    Container(
                      height: height * 0.075,
                      margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                      decoration: BoxDecoration(
                          color: searchBar,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade200)),
                      child: InkWell(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (context) {
                              return Container(
                                  width: double.infinity,
                                  height: height * 0.3,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(32)),
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: width * 0.06,
                                            right: width * 0.06,
                                            top: height * 0.025),
                                        child: const Text(
                                          "Select Gender",
                                          style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontFamily: "Urbanist",
                                              fontSize: 18,
                                              color: Colors.black),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: width * 0.06),
                                        child: Divider(
                                          color: borderColor_nonActive,
                                          height: height * 0.02,
                                        ),
                                      ),
                                      ...viewModel.genderOptions.map((option) {
                                        return Column(
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                viewModel.gender = option;
                                                Navigator.pop(context);
                                                viewModel.notifyListeners();
                                              },
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: height * 0.02),
                                                child: Text(
                                                  option,
                                                  style: const TextStyle(
                                                      fontFamily: "Urbanist",
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 14),
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      }),
                                    ],
                                  ));
                            },
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text(viewModel.gender,
                                  style: const TextStyle(
                                      fontFamily: "Urbanist",
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600)),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12.0),
                              child: SvgPicture.asset(
                                  "assets/svg/icons/arrow_down.svg"),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: height * 0.04),
                    CommonWidgets().PrimaryButton(
                      height * 0.065,
                      width,
                      "Add Employee",
                      primaryBtnColor,
                      Colors.white,
                      () {
                        final isValidated =
                            viewModel.formKey.currentState!.validate();
                        if (isValidated) {
                          viewModel.addEmployee(viewModel.employeeName.text,
                              viewModel.employeeEmail.text, context);
                        }
                      },
                    ),
                  ],
                ),
              ),
              viewModel.isLoading == true
                  ? CommonWidgets()
                      .loadingAnimation(height + appBatHeight, width)
                  : Container()
            ],
          ),
        );
      },
    );
  }
}
