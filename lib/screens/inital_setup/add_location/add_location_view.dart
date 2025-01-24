import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_companyProfile.dart';
import 'package:hrflex/models/Company_Intial_data.dart';
import 'package:hrflex/models/company_profile.dart';
import 'package:hrflex/screens/inital_setup/add_location/add_location_viewModel.dart';
import 'package:hrflex/screens/inital_setup/add_location/widgets.dart';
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
        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.white,
              appBar: PreferredSize(
                  preferredSize: Size(width, appBatHeight),
                  child: CommonWidgets()
                      .appBar(context, "Company Location", true)),
              body: Column(
                children: [
                  GlobalizationCompany.locations.length == 0
                      ? Container(
                          height: height * 0.04,
                          child: Text(
                            "No Location added",
                            style: TextStyle(
                                fontFamily: "urbanist",
                                fontSize: 15,
                                fontStyle: FontStyle.italic,
                                color: Colors.grey),
                          ),
                        )
                      : Container(),
                  // Location Widget
                  ...List.generate(
                    GlobalizationCompany.locations.length,
                    (index) {
                      return AddLocationWidgets().locationWidget(
                          context,
                          height,
                          width,
                          GlobalizationCompany.locations[index].addressTitle,
                          GlobalizationCompany.locations[index].address,
                          GlobalizationCompany.locations[index].isDefault);
                    },
                  ),
                  // add Location button
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, "/google_location");
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: width * 0.06, vertical: height * 0.02),
                      height: height * 0.05,
                      width: width,
                      decoration: BoxDecoration(
                          border: Border.all(color: primaryLinear2),
                          borderRadius: BorderRadius.circular(12)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add,
                            color: primaryBtnColor,
                            size: height * 0.03,
                          ),
                          CommonWidgets().text(
                              text: "Add Location",
                              fontSize: 15,
                              fontweight: FontWeight.w500,
                              color: primaryLinear2),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              bottomNavigationBar: Container(
                margin: EdgeInsets.symmetric(vertical: height * 0.02),
                child: CommonWidgets().PrimaryButton(
                  height * 0.07,
                  width,
                  "Complete",
                  primaryLinear2,
                  Colors.white,
                  () {
                    if (GlobalizationCompany.locations.isEmpty) {
                      CommonWidgets().snackBar("No Location Added", context);
                      return;
                    } else {
                      CompanyInitalData companyInitalData = CompanyInitalData(
                          companyId: GlobalizationCompany.company!.id,
                          companyInfo: GlobalizationCompany.companyInfo!,
                          locations: GlobalizationCompany.locations);

                      CompanyProfile companyProfile = CompanyProfile(
                          companyId: GlobalizationCompany.company!.id,
                          companyName:
                              GlobalizationCompany.company!.Companyname,
                          companySlogan: "",
                          companyCreatedAt: GlobalizationCompany
                              .companyInfo!.startingDate
                              .toString(),
                          companyOverview: "",
                          companyWebsite: "",
                          companyPhone: "",
                          email: GlobalizationCompanyprofile
                                  .companyProfile?.email ??
                              "as",
                          company_industry:
                              GlobalizationCompany.companyInfo!.industry,
                          companySizeMin: "",
                          companySizeMax: "",
                          headQuarters: "",
                          companyLinkedinLink: "",
                          companyGithubLink: "",
                          companyFacebookLink: "",
                          companyTwitterLink: "",
                          companyInstagramLink: "",
                          companyLocation: GlobalizationCompany.locations);

                      viewModel.completeFun(
                          context, companyInitalData, companyProfile);

                      // log(companyInitalData.toJson().toString());
                      log(companyProfile.toJson().toString());
                    }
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
