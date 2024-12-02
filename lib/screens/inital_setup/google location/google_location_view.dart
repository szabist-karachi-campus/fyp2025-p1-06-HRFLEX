import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/inital_setup/google%20location/google_location_viewModel.dart';
import 'package:stacked/stacked.dart';

class GoogleLocationView extends StatelessWidget {
  const GoogleLocationView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => GoogleLocationViewmodel(),
      builder: (context, viewModel, child) {
        double height = MediaQuery.of(context).size.height;
        double width = MediaQuery.of(context).size.width;
        double appBatHeight = AppBar().preferredSize.height;
        return Scaffold(
          extendBody: true,
          appBar: PreferredSize(
              preferredSize: Size(width, appBatHeight),
              child: CommonWidgets().appBar(context, "Add New Location", true)),
          body: Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/png/location.png"),
                  ),
                ),
              ),
            ],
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
                borderRadius: BorderRadius.only(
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
                          color: Colors.black,
                        ),
                        SizedBox(width: width * 0.01),
                        Container(
                          width: width * 0.7,
                          child: const Text(
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            "2099 Woodvine Rd, Lorman, Ms llaa  a acmsocnmon",
                            style: TextStyle(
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
                      Navigator.pushNamed(context, "/location_detail");
                    },
                  ),
                ],
              )
            ]),
          ),
        );
      },
    );
  }
}

class draggableScrollableSheetWidget extends StatelessWidget {
  const draggableScrollableSheetWidget({
    super.key,
    required this.height,
    required this.width,
  });

  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
        initialChildSize: 0.4, // Start at 30% of screen height
        minChildSize: 0.3, // Minimum height
        maxChildSize: 0.8, // Maximum height
        builder: (context, scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(28), // Rounded corners
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                ),
              ],
            ),
            child: Column(
              children: [
                // Handle
                Padding(
                  padding: EdgeInsets.only(top: 8.0, bottom: height * 0.02),
                  child: Container(
                    width: width * 0.1,
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),

                // Main content
                Container(),
              ],
            ),
          );
        });
  }
}


                          // Main content
                          // SingleChildScrollView(
                          //   child: Column(
                          //     children: [
                          //       // Current Address from Google
                          //       Container(
                          //         width: width,
                          //         height: height * 0.065,
                          //         margin: EdgeInsets.symmetric(
                          //             horizontal: width * 0.06),
                          //         padding: EdgeInsets.symmetric(
                          //             horizontal: width * 0.04),
                          //         decoration: BoxDecoration(
                          //             color: Colors.grey.shade400,
                          //             borderRadius: BorderRadius.circular(14)),
                          //         child: Row(
                          //           children: [
                          //             SvgPicture.asset(
                          //               "assets/svg/Location.svg",
                          //               height: height * 0.035,
                          //               color: Colors.black,
                          //             ),
                          //             SizedBox(width: width * 0.01),
                          //             Container(
                          //               width: width * 0.7,
                          //               child: const Text(
                          //                 overflow: TextOverflow.ellipsis,
                          //                 maxLines: 1,
                          //                 "2099 Woodvine Rd, Lorman, Ms llaa  a acmsocnmon",
                          //                 style: TextStyle(
                          //                     fontFamily: "Urbanist",
                          //                     color: Colors.black,
                          //                     fontSize: 16,
                          //                     fontWeight: FontWeight.w500),
                          //               ),
                          //             ),
                          //           ],
                          //         ),
                          //       ),

                          //       // complete address text
                          //       CommonWidgets().text(
                          //           text: "Complete Address",
                          //           fontSize: 14,
                          //           fontweight: FontWeight.w600,
                          //           color: Colors.black),

                          //       // complete address from user
                          //       CommonWidgets().Input(
                          //         icon: "",
                          //         height: height,
                          //         width: width,
                          //         fun: (p0) {},
                          //         controller: viewModel.address,
                          //         hintText:
                          //             "E.g. Mountain View, California, United States",
                          //         keyboardType: TextInputType.streetAddress,
                          //         verticalPadding: height * 0.016,
                          //       ),
                          //       CommonWidgets().Input(
                          //         icon: "",
                          //         height: height,
                          //         width: width,
                          //         fun: (p0) {},
                          //         controller: viewModel.address,
                          //         hintText:
                          //             "E.g. Mountain View, California, United States",
                          //         keyboardType: TextInputType.streetAddress,
                          //         verticalPadding: height * 0.016,
                          //       )
                          //     ],
                          //   ),
                          // ),