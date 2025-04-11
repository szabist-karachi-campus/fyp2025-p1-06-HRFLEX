import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/models/Shifts.dart';
import 'package:hrflex/models/coordinate.dart';
import 'package:hrflex/screens/inital_setup/manual_location/location_detail_viewModel.dart';
import 'package:hrflex/screens/inital_setup/manual_location/widgets.dart';
import 'package:stacked/stacked.dart';

class LocationDetailView extends StatelessWidget {
  Coordinates? coordinates;
  String? googleAddress;
  LocationDetailView(this.coordinates, this.googleAddress);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBatHeight = AppBar().preferredSize.height;
    return ViewModelBuilder.reactive(
      viewModelBuilder: () =>
          LocationDetailViewmodel(coordinates, googleAddress),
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
              child: Form(
                key: viewModel.formKey,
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
                      fun: viewModel.validateCompleteAddress,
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
                      fun: viewModel.validateAddressTitle,
                      controller: viewModel.title,
                      hintText: "E.g. Head Branch Location",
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
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(20)),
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

                    viewModel.shifts.isNotEmpty
                        ? ListView.builder(
                            shrinkWrap:
                                true, // Allows ListView to take only the necessary height
                            physics:
                                const NeverScrollableScrollPhysics(), // Prevents internal scrolling
                            scrollDirection: Axis.vertical,
                            itemCount: viewModel.shifts.length,
                            itemBuilder: (context, index) {
                              return LocationDetailWidgets().shiftWidget(
                                context,
                                height,
                                width,
                                 viewModel.shifts[index],
                                () => viewModel.deleteShift(index),
                              );
                            },
                          )
                        : const Center(
                            child: Text(
                              "No Shift Added",
                              style: TextStyle(
                                  color: Colors.grey,
                                  fontFamily: "urbanist",
                                  fontStyle: FontStyle.italic),
                            ),
                          ),
                    // add Shift button
                    InkWell(
                      onTap: () async {
                        final result =
                            await Navigator.pushNamed(context, "/sift_add")
                                as Shift;

                        // GlobalizationCompany.shifts!.add(result);
                        viewModel.shifts.add(result);
                        viewModel.notifyListeners();
                      },
                      child: Container(
                        margin: EdgeInsets.only(top: height * 0.02),
                        height: height * 0.05,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    const Color.fromARGB(255, 129, 141, 152)),
                            borderRadius: BorderRadius.circular(12)),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add,
                              color: Colors.blue,
                            ),
                            Text(
                              "Add Shift",
                              style: TextStyle(color: Colors.blue),
                            )
                          ],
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
                            text: "Set as Primary Location",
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
          ),
          bottomNavigationBar: // Button to submit
              Container(
            margin:
                EdgeInsets.symmetric(horizontal: width * 0.06, vertical: 10),
            child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  viewModel.completeFun(context);
                },
                child: Container(
                  height: height * 0.075,
                  width: width,
                  decoration: BoxDecoration(
                      color: const Color.fromRGBO(33, 140, 116, 1),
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
