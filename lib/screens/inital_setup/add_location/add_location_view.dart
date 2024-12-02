import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/screens/inital_setup/add_location/add_location_viewModel.dart';
import 'package:stacked/stacked.dart';

class AddLocationView extends StatelessWidget {
  const AddLocationView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.reactive(
      viewModelBuilder: () => AddLocationViewmodel(),
      builder: (context, viewModel, child) {
        double height = MediaQuery.of(context).size.height;
        double width = MediaQuery.of(context).size.width;
        double appBatHeight = AppBar().preferredSize.height;
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
              preferredSize: Size(width, appBatHeight),
              child: CommonWidgets().appBar(context, "Company Location", true)),
          body: Column(
            children: [
              // Location
              Container(
                height: height * 0.09,
                width: width,
                margin: EdgeInsets.symmetric(
                    horizontal: width * 0.06, vertical: width * 0.04),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [CommonWidgets().shadowBorder()],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: height * 0.07,
                      width: height * 0.07,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color.fromRGBO(27, 172, 75, 0.1)),
                      child: Container(
                        margin: EdgeInsets.all(9),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle, color: primaryLinear1),
                        child: Container(
                          padding: EdgeInsets.all(8),
                          child: SvgPicture.asset(
                            "assets/svg/Location.svg",
                          ),
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            CommonWidgets().text(
                                text: "Karachi Branch",
                                fontSize: 14,
                                fontweight: FontWeight.w600,
                                color: Colors.black),
                            Container(
                              height: height * 0.035,
                              width: width * 0.16,
                              margin: EdgeInsets.only(left: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Color.fromRGBO(27, 172, 75, 0.1),
                              ),
                              child: Center(
                                child: CommonWidgets().text(
                                    text: "Default",
                                    fontSize: 10,
                                    fontweight: FontWeight.w600,
                                    color: primaryLinear1),
                              ),
                            ),
                          ],
                        ),
                        CommonWidgets().text(
                            text: "Clifton Block 8, F 64/B",
                            fontSize: 14,
                            fontweight: FontWeight.w400,
                            color: Color.fromRGBO(97, 97, 97, 1)),
                      ],
                    ),
                    const Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Icon(
                        Icons.edit,
                        color: primaryLinear1,
                        size: 25,
                      ),
                    )
                  ],
                ),
              ),

              // add Location button
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, "/google_location");
                },
                child: Container(
                  height: height * 0.05,
                  width: width * 0.25,
                  decoration: BoxDecoration(
                      color: primaryLinear2,
                      borderRadius: BorderRadius.circular(12)),
                  child: Icon(
                    Icons.add,
                    color: Colors.white,
                    size: height * 0.03,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
