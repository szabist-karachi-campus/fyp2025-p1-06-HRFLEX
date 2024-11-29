import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/inital_setup/manual_location/location_detail_viewModel.dart';
import 'package:hrflex/screens/inital_setup/manual_location/widgets.dart';
import 'package:stacked/stacked.dart';

class LocationDetailView extends StatelessWidget {
  const LocationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBatHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => LocationDetailViewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: Size(width, appBatHeight),
            child: CommonWidgets().appBar(context, "Location Details", true),
          ),
          body: Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // complete address text
                  CommonWidgets().text(
                      text: "Complete Address",
                      fontSize: 16,
                      fontweight: FontWeight.w600,
                      color: Colors.black),
                  SizedBox(height: height * 0.012),

                  // complete address from user
                  CommonWidgets().Input(
                    icon: "",
                    height: height,
                    width: width,
                    fun: (p0) {},
                    controller: viewModel.address,
                    hintText: "E.g. Mountain View, California, United States",
                    keyboardType: TextInputType.streetAddress,
                    verticalPadding: height * 0.02,
                  ),
                  SizedBox(height: height * 0.02),

                  // Title text
                  CommonWidgets().text(
                      text: "Address Title",
                      fontSize: 16,
                      fontweight: FontWeight.w600,
                      color: Colors.black),
                  SizedBox(height: height * 0.012),

                  // title address textfield
                  CommonWidgets().Input(
                    icon: "",
                    height: height,
                    width: width,
                    fun: (p0) {},
                    controller: viewModel.address,
                    hintText: "E.g. Mountain View, California, United States",
                    keyboardType: TextInputType.streetAddress,
                    verticalPadding: height * 0.02,
                  ),

                  SizedBox(height: height * 0.02),

                  // Title text
                  CommonWidgets().text(
                      text: "Range for Attendence tracking",
                      fontSize: 14,
                      fontweight: FontWeight.w600,
                      color: Colors.black),
                  SizedBox(height: height * 0.012),

                  // chips for range selection
                  Wrap(
                      direction: Axis.horizontal,
                      spacing: width * 0.03,
                      runSpacing: height * 0.02,
                      children: List.generate(
                        viewModel.distance.length,
                        (index) {
                          return InkWell(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            onTap: () {
                              viewModel.selectedDistance =
                                  viewModel.distance[index];
                              viewModel.notifyListeners();
                            },
                            child: LocationDetailWidgets().chip(
                                height,
                                width,
                                viewModel.distance[index],
                                viewModel.selectedDistance ==
                                        viewModel.distance[index]
                                    ? true
                                    : false),
                          );
                        },
                      )),

                  Divider(
                    height: height * 0.05,
                    color: Colors.grey.shade200,
                  ),

                  // attendence shift
                  CommonWidgets().text(
                      text: "Attendence Shift",
                      fontSize: 16,
                      fontweight: FontWeight.w600,
                      color: Colors.black),
                  SizedBox(height: height * 0.012),

                  // no sift added text
                  Center(
                    child: Text(
                      "No Shift Added",
                      style: TextStyle(
                          color: Colors.grey.shade400,
                          fontFamily: "urbanist",
                          fontStyle: FontStyle.italic),
                    ),
                  ),
                  SizedBox(height: 10),

                  // add timing
                  Center(
                    child: Container(
                      height: height * 0.05,
                      width: width * 0.22,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                backgroundColor: Colors.white,
                                content: ;
                              );
                            },
                          );
                        },
                        child: Container(
                          height: height * 0.05,
                          width: width * 0.2,
                          decoration: BoxDecoration(
                              color: primaryLinear1,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [CommonWidgets().shadowBorder()]),
                          child: Center(
                            child: CommonWidgets().text(
                                text: "Add Shift",
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),

                  Divider(
                    height: height * 0.05,
                    color: Colors.grey.shade200,
                  ),

                  // set as default
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonWidgets().text(
                          text: "Set as Default",
                          fontSize: 14,
                          fontweight: FontWeight.w500,
                          color: Colors.black),
                      Switch(
                        activeColor: Colors.green,
                        value: viewModel.isDefault,
                        onChanged: (value) {
                          viewModel.isDefault = value;
                          viewModel.notifyListeners();
                        },
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: // Button to submit
              Container(
            margin:
                EdgeInsets.symmetric(horizontal: width * 0.06, vertical: 10),
            child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {},
                child: Container(
                  height: height * 0.075,
                  width: width,
                  decoration: BoxDecoration(
                      color: Color.fromRGBO(33, 140, 116, 1),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [CommonWidgets().shadowBorder()]),
                  child: Center(
                    child: CommonWidgets().text(
                        text: "Confirm",
                        fontSize: 16,
                        fontweight: FontWeight.w600,
                        color: Colors.white),
                  ),
                )),
          ),
        );
      },
    );
  }
}
