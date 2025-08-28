import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/models/coordinate.dart';
import 'package:hrflex/screens/inital_setup/google%20location/google_location_viewModel.dart';
import 'package:stacked/stacked.dart';

class GoogleLocationView extends StatelessWidget {
  const GoogleLocationView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => GoogleLocationViewmodel(),
      onViewModelReady: (viewModel) => viewModel.onReady(context),
      builder: (context, viewModel, child) {
        double height = MediaQuery.of(context).size.height;
        double width = MediaQuery.of(context).size.width;
        double appBatHeight = AppBar().preferredSize.height;
        return Scaffold(
          backgroundColor: Colors.white,
          extendBody: true,
          appBar: PreferredSize(
              preferredSize: Size(width, appBatHeight),
              child: CommonWidgets().appBarwithSuffix(
                context,
                "Add New Location",
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back),
                ),
                Container(
                  padding: EdgeInsets.only(right: width * 0.06),
                  child: IconButton(
                      onPressed: () async {
                        LatLng getLocation =
                            await Navigator.pushNamed(context, "/SearchView")
                                as LatLng;

                        viewModel.getAddress(getLocation);
                        // ignore: use_build_context_synchronously
                        viewModel.cameraToPosition(context, getLocation);
                      },
                      icon: SvgPicture.asset(
                        "assets/svg/search.svg",
                        height: 30,
                      )),
                ),
              )),
          body: SizedBox(
            height: height * 0.6,
            child: Stack(
              children: [
                viewModel.currentLocation == null
                    ? Center(child: CommonWidgets().circularProgressIndecator())
                    : GoogleMap(
                        initialCameraPosition: CameraPosition(
                            target: viewModel.currentLocation!, zoom: 20),
                        onMapCreated: (controller) {
                          viewModel.mapcontroller.complete(controller);
                        },
                        onCameraIdle: () {
                          viewModel.getAddress(viewModel.currentLocation!);
                        },
                        onCameraMove: (position) {
                          viewModel.currentLocation = LatLng(
                              position.target.latitude,
                              position.target.longitude);
                        },
                      ),
                viewModel.currentLocation != null
                    ? Center(
                        child: SvgPicture.asset("assets/svg/marker.svg"),
                      )
                    : Container(),
              ],
            ),
          ),
          bottomNavigationBar: Container(
            height: height * 0.35,
            decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 10,
                      offset: const Offset(1, 1),
                      spreadRadius: 5)
                ],
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32))),
            child: Column(children: [
              //  Main content
              Column(
                children: [
                  SizedBox(height: height * 0.01),
                  // Title
                  CommonWidgets().text(
                      text: "Your Location",
                      fontSize: height * 0.032,
                      fontweight: FontWeight.w600,
                      color: primaryLinear2),
                  Divider(
                    color: Colors.grey.shade200,
                    endIndent: width * 0.06,
                    indent: width * 0.06,
                  ),

                  // Current Address from Google
                  Container(
                    width: width,
                    height: height * 0.065,
                    margin: EdgeInsets.symmetric(
                        horizontal: width * 0.06, vertical: height * 0.02),
                    padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                    decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(14)),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          "assets/svg/Location.svg",
                          height: height * 0.035,
                          // ignore: deprecated_member_use
                          color: Colors.black,
                        ),
                        SizedBox(width: width * 0.01),
                        SizedBox(
                          width: width * 0.7,
                          child: viewModel.isLoading == true
                              ? Center(
                                  child: SizedBox(
                                      height: height * 0.035,
                                      width: height * 0.035,
                                      child: CommonWidgets()
                                          .circularProgressIndecator()))
                              : Text(
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  viewModel.googleAddress,
                                  style: const TextStyle(
                                      fontFamily: "Urbanist",
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500),
                                ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.05),
                  // button
                  CommonWidgets().PrimaryButton(
                    height * 0.07,
                    width,
                    "Continue",
                    primaryLinear2,
                    Colors.white,
                    () {
                      Coordinates coordinates = Coordinates(
                          longitude: viewModel.currentLocation!.longitude,
                          latitude: viewModel.currentLocation!.latitude);

                      Navigator.pushNamed(context, "/location_detail",
                          arguments: {
                            'coordinates': coordinates,
                            'address': viewModel.googleAddress
                          });
                    },
                  ),
                ],
              )
            ]),
          ),
          floatingActionButton: FloatingActionButton(
              backgroundColor: Colors.white,
              elevation: 3,
              shape: const CircleBorder(),
              child: const Icon(Icons.location_searching_rounded,
                  color: primaryLinear2),
              onPressed: () {
                viewModel.cameratoCurrentPostion(context);
                viewModel.getAddress(viewModel.currentLocation!);
              }),
        );
      },
    );
  }
}
